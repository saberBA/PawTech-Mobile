import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
// Automatic FlutterFlow imports
// Imports other custom actions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:http/http.dart' as http;

Map<String, dynamic> _localFallbackAnalysis(String text) {
  final t = text.toLowerCase();

  String organ = 'Unknown';
  if (t.contains('coeur') || t.contains('heart')) organ = 'Heart';
  if (t.contains('poumon') || t.contains('lung') || t.contains('respir')) {
    organ = 'Lungs';
  }
  if (t.contains('foie') || t.contains('liver')) organ = 'Liver';
  if (t.contains('rein') || t.contains('kidney')) organ = 'Kidneys';
  if (t.contains('estomac') || t.contains('stomach')) organ = 'Stomach';
  if (t.contains('intestin') || t.contains('bowel')) organ = 'Intestines';
  if (t.contains('peau') || t.contains('skin')) organ = 'Skin';
  if (t.contains('oeil') || t.contains('eye')) organ = 'Eyes';
  if (t.contains('oreille') || t.contains('ear')) organ = 'Ears';

  String sign = 'No specific signs mentioned';
  final signs = <String>[];
  if (t.contains('douleur') || t.contains('pain')) signs.add('pain');
  if (t.contains('fièvre') || t.contains('fievre') || t.contains('fever')) {
    signs.add('fever');
  }
  if (t.contains('toux') || t.contains('cough')) signs.add('cough');
  if (t.contains('gonflement') || t.contains('swelling')) {
    signs.add('swelling');
  }
  if (t.contains('fatigue')) signs.add('fatigue');
  if (t.contains('vom') || t.contains('naus')) signs.add('digestive symptoms');
  if (t.contains('diarrh')) signs.add('diarrhea');
  if (t.contains('saign') || t.contains('bleed')) signs.add('bleeding');

  if (signs.isNotEmpty) {
    sign = signs.join(', ');
  }

  return {
    'organ': organ,
    'sign': sign,
    'success': true,
    'fallback': true,
  };
}

Future<dynamic> analyzeDiagnostic(
  String diagnosticText,
  String apiKey,
) async {
  // Liste des modèles par ordre de priorité
  final List<String> models = [
    "gemini-2.5-flash",
    "gemini-2.0-flash",
    "gemini-1.5-flash",
  ];

  // Prompt d'analyse médicale
  const String analysisPrompt = """
You are a medical diagnostic assistant. Analyze the following diagnostic text and extract TWO things:

1. ORGAN: Which organ or body system is affected? (e.g., Heart, Lungs, Liver, Kidneys, Brain, Stomach, Intestines, Skin, Eyes, Ears, etc.)
2. SIGN: What are the symptoms or clinical signs described? (e.g., pain, swelling, fever, cough, bleeding, difficulty breathing, etc.)

Return ONLY a JSON object in this exact format:
{"organ": "the organ name", "sign": "the symptom/sign description"}

If no organ is found, use "Unknown".
If no sign is found, use "No specific signs mentioned".

Diagnostic text: """;

  for (String modelName in models) {
    final String url =
        "https://generativelanguage.googleapis.com/v1beta/models/$modelName:generateContent?key=$apiKey";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": "$analysisPrompt $diagnosticText"}
              ]
            }
          ],
          "generationConfig": {
            "temperature": 0.3,
            "maxOutputTokens": 200,
          }
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        // Vérification de la structure de réponse Gemini
        if (jsonResponse['candidates'] == null ||
            jsonResponse['candidates'].isEmpty) {
          continue;
        }

        String resultText =
            jsonResponse['candidates'][0]['content']['parts'][0]['text'];

        // Extraction propre du JSON (au cas où l'IA ajoute du texte avant ou après)
        String jsonText = resultText;
        if (resultText.contains('{') && resultText.contains('}')) {
          int start = resultText.indexOf('{');
          int end = resultText.lastIndexOf('}') + 1;
          jsonText = resultText.substring(start, end);
        }

        final Map<String, dynamic> result = jsonDecode(jsonText);
        return {
          'organ': result['organ'] ?? 'Unknown',
          'sign': result['sign'] ?? 'No specific signs mentioned',
          'success': true,
        };
      } else {
        final errorBody = jsonDecode(response.body);
        final errorMsg = (errorBody['error']?['message'] ?? '').toString();
        print("Erreur Gemini ($modelName): ${response.body}");

        final isQuotaError = response.statusCode == 429 ||
            errorMsg.toLowerCase().contains('quota') ||
            errorMsg.toLowerCase().contains('rate limit') ||
            errorMsg.toLowerCase().contains('exceeded your current quota');

        if (isQuotaError) {
          final fallback = _localFallbackAnalysis(diagnosticText);
          return {
            ...fallback,
            'warning':
                'Quota IA dépassé. Résultat estimé localement, sans appel API.',
          };
        }

        return {
          'organ': 'Erreur API',
          'sign': 'Service IA indisponible. Réessaie plus tard.',
          'success': false,
        };
      }
    } catch (e) {
      print("Erreur lors de l'appel $modelName: $e");
    }
  }

  return {
    'organ': 'Erreur',
    'sign': 'Impossible de contacter le service IA.',
    'success': false,
  };
}

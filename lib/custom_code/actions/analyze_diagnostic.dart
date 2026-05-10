// Automatic FlutterFlow imports
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:http/http.dart' as http;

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
        // En cas d'erreur API, on renvoie le détail pour t'aider à débugger
        final errorBody = jsonDecode(response.body);
        print("Erreur Gemini ($modelName): ${response.body}");
        return {
          'organ': 'Erreur API',
          'sign':
              'Détail: ${errorBody['error']['message'] ?? response.statusCode}',
          'success': false,
        };
      }
    } catch (e) {
      print("Erreur lors de l'appel $modelName: $e");
    }
  }

  return {
    'organ': 'Erreur',
    'sign': 'Impossible de contacter le service de diagnostic.',
    'success': false,
  };
}


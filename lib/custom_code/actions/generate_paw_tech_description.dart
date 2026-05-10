// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

import 'dart:convert';
import 'package:http/http.dart' as http;

Future<String> generatePawTechDescription(
  String productTitle,
  String apiKey,
) async {
  // 1. List of models to try (Mirroring your Java MODELS list)
  final List<String> models = [
    "gemini-2.5-flash",
    "gemini-2.0-flash",
    "gemini-1.5-flash",
  ];

  // 2. The PawTech System Prompt from your Java code
  const String systemPrompt =
      "You are a PawTech user reporting a problem. Write a detailed description (maximum 1000 characters) explaining MY problem on PawTech. "
      "Use 'I' and 'my' to describe the issue from the user's perspective. "
      "Describe: what the problem is, why it matters to me, and how it affects my experience on PawTech. "
      "Write as one natural paragraph using first-person language. No bullet points, no sections, no formatting. "
      "Be clear and direct. "
      "If my problem is not related to PawTech services (Adoption, Veterinary, Pet Shop, Events, Donations, Grooming), "
      "say: 'My problem is not related to PawTech services.' "
      "My problem title: ";

  for (String modelName in models) {
    final String url =
        "https://generativelanguage.googleapis.com/v1beta/models/$modelName:generateContent?key=$apiKey";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        // Inside the http.post body
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": "$systemPrompt $productTitle"}
              ]
            }
          ],
          "generationConfig": {
            "temperature": 0.7,
            "maxOutputTokens": 1000, // Important for long descriptions!
            "topP": 0.95,
          }
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return jsonResponse['candidates'][0]['content']['parts'][0]['text'];
      } else {
        print("Model $modelName failed: ${response.statusCode}");
      }
    } catch (e) {
      print("Error calling $modelName: $e");
    }
  }

  return "I'm having trouble connecting to PawTech AI right now. Please try again later.";
}

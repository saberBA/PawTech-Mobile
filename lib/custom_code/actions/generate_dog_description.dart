// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:http/http.dart' as http;

Future<String> generateDogDescription(
  String apiKey,
  String name,
  int age,
  String breed,
  String gender,
  String size,
  double weight,
  bool vaccinated,
  String healthStatus,
  String arrivalDate,
) async {
  final List<String> models = [
    "gemini-2.5-flash",
    "gemini-2.0-flash",
    "gemini-1.5-flash",
  ];

  final String prompt = """
Write a long, warm, emotional and deeply personal dog adoption story of exactly 5000 characters for this dog.

Name: $name
Age: $age years
Breed: $breed
Gender: $gender
Size: $size
Weight: $weight kg
Vaccinated: $vaccinated
Health Status: $healthStatus
Arrival Date: $arrivalDate

Guidelines:
- Write in a flowing, emotional narrative style as if telling the dog's life story
- Start with the dog's personality and what makes them unique
- Describe their daily behavior, favorite activities, and quirks
- Talk about how they interact with people, their energy level, and their affection
- Describe what their perfect forever home looks like
- End with a heartfelt personal appeal to potential adopters
- Write as one long continuous narrative with no bullet points, no headers, no formatting
- Be rich in detail, emotion and imagery
- Target exactly 5000 characters total
""";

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
                {"text": prompt}
              ]
            }
          ],
          "generationConfig": {
            "temperature": 0.9,
            "maxOutputTokens": 4096,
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

  return "Unable to generate description right now. Please try again later.";
}

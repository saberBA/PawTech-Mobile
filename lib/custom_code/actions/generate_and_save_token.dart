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
import 'dart:math' as math;
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<String?> generateAndSaveToken(String email) async {
  String token = (math.Random().nextInt(900000) + 100000).toString();

  try {
    // 1. Save to Firestore
    await FirebaseFirestore.instance.collection('password_resets').add({
      'email': email,
      'token': token,
      'token_creation': FieldValue.serverTimestamp(),
      'is_verified': false,
    });

    // 2. Send the Email via EmailJS API
    await http.post(
      Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'service_id': 'service_kkfomv6',
        'template_id': 'template_pz00alj',
        'user_id': 'IZa3CtalksPRxfTgt',
        'template_params': {
          'email': email,
          'token': token,
        },
      }),
    );

    return token;
  } catch (e) {
    print("Error: $e");
    return null;
  }
}

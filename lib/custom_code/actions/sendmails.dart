// Automatic FlutterFlow imports
// Imports other custom actions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:http/http.dart' as http;
import 'dart:convert';

Future<int> sendmails(
  String? name,
  String? email,
  String? title,
  String? message,
  String? priority,
) async {
  try {
    // Provide default values for null parameters
    name = name ?? '';
    email = email ?? '';
    title = title ?? '';
    message = message ?? '';
    priority = priority ?? '';

    // Validate required fields
    if (email.isEmpty) {
      print('Error: Email address is required');
      return 400; // Bad request
    }

    final url = Uri.parse("https://api.emailjs.com/api/v1.0/email/send");

    const serviceId = "service_eyjmtcb";
    const templateId = "template_8nr1ngp";
    const userId = "IZa3CtalksPRxfTgt";

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({
        "service_id": serviceId,
        "template_id": templateId,
        "user_id": userId,
        "template_params": {
          "name": name,
          "title": title,
          "message": message,
          "email": email,
          "priority": priority,
        }
      }),
    );

    // Log the response for debugging
    if (response.statusCode == 200) {
      print('Email sent successfully to: $email');
    } else {
      print('Failed to send email. Status: ${response.statusCode}');
      print('Response body: ${response.body}');
    }

    return response.statusCode;
  } catch (e) {
    print('Error sending email: $e');
    return 500; // Internal server error
  }
}

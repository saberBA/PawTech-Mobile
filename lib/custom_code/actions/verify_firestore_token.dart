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
Future<bool> verifyFirestoreToken(
  String email,
  String token,
) async {
  try {
    // 1. Find the latest unverified token for this email
    final snapshots = await FirebaseFirestore.instance
        .collection('password_resets')
        .where('email', isEqualTo: email)
        .where('token', isEqualTo: token)
        .where('is_verified', isEqualTo: false)
        .orderBy('token_creation', descending: true)
        .limit(1)
        .get();

    if (snapshots.docs.isEmpty) {
      return false; // Code is flat out wrong
    }

    final doc = snapshots.docs.first;
    final Timestamp creationTimestamp = doc['token_creation'];
    final DateTime creationTime = creationTimestamp.toDate();
    final DateTime now = DateTime.now();

    // 2. Check if the code was created more than 15 minutes ago
    if (now.difference(creationTime).inMinutes > 15) {
      return false; // Code expired
    }

    // 3. Mark as verified so it can't be used again
    await doc.reference.update({'is_verified': true});

    return true;
  } catch (e) {
    print("Verification Error: $e");
    return false;
  }
}

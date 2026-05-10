// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<String?> updatePassword(
  String email,
  String newPassword,
  String confirmNewPassword,
) async {
  // 1. Validate inputs
  if (email.isEmpty) {
    return "Email is required!";
  }

  if (newPassword != confirmNewPassword) {
    return "Passwords do not match!";
  }

  if (newPassword.length < 8) {
    return "Password must be at least 8 characters long!";
  }

  try {
    print("=== Looking for user with email: $email ===");

    // 2. Find the user in Firestore by email
    final QuerySnapshot userQuery = await FirebaseFirestore.instance
        .collection('users') // Your collection name
        .where('email', isEqualTo: email)
        .limit(1)
        .get();

    // 3. Check if user exists
    if (userQuery.docs.isEmpty) {
      return "User not found with email: $email";
    }

    final userDoc = userQuery.docs.first;
    final userData = userDoc.data() as Map<String, dynamic>;

    print("✅ User found! UID: ${userDoc.id}");

    // 4. Update password in Firestore
    await userDoc.reference.update({
      'password': newPassword,
      'passwordUpdatedAt': FieldValue.serverTimestamp(),
      'updatedWithoutLogin': true,
    });

    print("✅ Password updated in Firestore");

    // 5. Also try to update Firebase Auth if possible (optional)
    try {
      // Send password reset email instead of direct update (more secure)
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      print("✅ Password reset email sent as well");
    } catch (authError) {
      print("Could not send reset email: $authError");
      // Don't fail - Firestore update already succeeded
    }

    return null; // Success
  } catch (e) {
    print("Error: $e");
    return "Error updating password: ${e.toString()}";
  }
}

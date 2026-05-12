// Automatic FlutterFlow imports
import '/backend/backend.dart';
// Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<dynamic> analyzeAndSaveReclamations() async {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  try {
    final QuerySnapshot reclamationSnapshot =
        await db.collection('Reclamation').get();
    if (reclamationSnapshot.docs.isEmpty) return null;

    // 1. Clean up old notifications using Batch (efficient)
    final WriteBatch batch = db.batch();
    final QuerySnapshot oldNotifications =
        await db.collection('notification').get();
    for (var doc in oldNotifications.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();

    List<Map<String, dynamic>> highUrgencyResults = [];

    // 2. Run Analysis logic
    for (var doc in reclamationSnapshot.docs) {
      final Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      final String title = data['Title']?.toString() ?? '';
      final String description = data['Description']?.toString() ?? '';
      final String fullText =
          "$title $description".toLowerCase(); // FIXED: use fullText

      int score = 0;

      // --- CATEGORY 1: PAYMENT & FINANCIAL (HIGHEST) ---
      if (fullText.contains('payment') || // FIXED: changed 'text' to 'fullText'
          fullText.contains('money') ||
          fullText.contains('refund')) {
        score += 45;
      }
      if (fullText.contains('subscription') ||
          fullText.contains('billing') ||
          fullText.contains('charge')) {
        score += 35;
      }
      if (fullText.contains('transaction') ||
          fullText.contains('credit card') ||
          fullText.contains('wallet')) {
        score += 40;
      }

      // --- CATEGORY 2: SYSTEM ACCESS (CRITICAL) ---
      if (fullText.contains('login') ||
          fullText.contains('password') ||
          fullText.contains('account')) {
        score += 50;
      }
      if (fullText.contains('access') ||
          fullText.contains('permission') ||
          fullText.contains('denied')) {
        score += 40;
      }
      if (fullText.contains('verification') ||
          fullText.contains('otp') ||
          fullText.contains('signup')) {
        score += 30;
      }

      // --- CATEGORY 3: STABILITY & BUGS (HIGH) ---
      if (fullText.contains('crash') ||
          fullText.contains('freeze') ||
          fullText.contains('restart')) {
        score += 45;
      }
      if (fullText.contains('broken') ||
          fullText.contains('error') ||
          fullText.contains('bug')) {
        score += 30;
      }
      if (fullText.contains('slow') ||
          fullText.contains('lag') ||
          fullText.contains('loading')) {
        score += 20;
      }
      if (fullText.contains('blank') ||
          fullText.contains('white screen') ||
          fullText.contains('not working')) {
        score += 35;
      }

      // --- CATEGORY 4: USER SENTIMENT & URGENCY (MODIFIERS) ---
      if (fullText.contains('urgent') ||
          fullText.contains('asap') ||
          fullText.contains('immediately')) {
        score += 30;
      }
      if (fullText.contains('angry') ||
          fullText.contains('frustrated') ||
          fullText.contains('disappointed')) {
        score += 25;
      }
      if (fullText.contains('help') ||
          fullText.contains('please') ||
          fullText.contains('support')) {
        score += 10;
      }
      if (fullText.contains('security') ||
          fullText.contains('hack') ||
          fullText.contains('privacy')) {
        score += 55;
      }

      // --- CATEGORY 5: CONTENT & UI (LOW) ---
      if (fullText.contains('typo') ||
          fullText.contains('color') ||
          fullText.contains('image')) {
        score += 5;
      }
      if (fullText.contains('feature') ||
          fullText.contains('suggestion') ||
          fullText.contains('improve')) {
        score += 10;
      }

      final int finalScore = score.clamp(0, 100);

      // ONLY SAVE IF URGENCY IS HIGHER THAN 50%
      if (finalScore > 50) {
        String priority = "High";
        if (finalScore >= 70) {
          priority = "High";
        } else if (finalScore >= 40) {
          priority = "Medium";
        }

        final Map<String, dynamic> entry = {
          'id': doc.id,
          'title': title,
          'description': description.length > 100
              ? "${description.substring(0, 100)}..."
              : description,
          'status': data['Status']?.toString() ?? 'Pending',
          'calculatedPriority': priority,
          'urgencyPercentage': finalScore,
          'dateString':
              data['Date_send']?.toString() ?? DateTime.now().toIso8601String(),
        };

        // SAVE to notification collection
        await db.collection('notification').add({
          ...entry,
          'createdAt': FieldValue.serverTimestamp(),
        });

        highUrgencyResults.add(entry);
        print("Saved: $title - Urgency: $finalScore%");
      } else {
        print("Skipped: $title - Urgency: $finalScore% (below 50 threshold)");
      }
    }

    // 3. Sort and Return the results (only those > 50)
    highUrgencyResults.sort((a, b) => (b['urgencyPercentage'] as int)
        .compareTo(a['urgencyPercentage'] as int));

    print("Total saved: ${highUrgencyResults.length} notifications");
    return highUrgencyResults.isNotEmpty ? highUrgencyResults : null;
  } catch (e) {
    debugPrint("Analysis Error: $e");
    return null;
  }
}

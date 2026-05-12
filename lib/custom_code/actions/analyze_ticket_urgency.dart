// Automatic FlutterFlow imports
// Imports other custom actions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!



Future<dynamic> analyzeTicketUrgency(
  String title,
  String description,
) async {
  // 1. Combine and Clean Text with safety for nulls
  String cleanTitle = title ?? "";
  String cleanDescription = description ?? "";
  String fullText = ("$cleanTitle $cleanDescription").toLowerCase();

  // ==================== KEYWORD LISTS ====================
  List<String> criticalKeywords = [
    'payment',
    'credit card',
    'pay',
    'checkout',
    'transaction',
    'money',
    'purchase',
    'buy',
    'security',
    'hack',
    'breach',
    'data loss',
    'crash',
    'freeze',
    'not working',
    'broken',
    'error',
    'can\'t login',
    'cannot login',
    'locked out'
  ];

  List<String> urgencyKeywords = [
    'asap',
    'urgent',
    'immediately',
    'right now',
    'fast',
    'emergency',
    'critical',
    'blocking',
    'stuck',
    'waiting',
    'deadline',
    'today',
    'now'
  ];

  List<String> impactKeywords = [
    'all users',
    'everyone',
    'multiple users',
    'widespread',
    'global',
    'entire app',
    'every time',
    'always'
  ];

  List<String> businessKeywords = [
    'adoption',
    'adopt',
    'pet',
    'dog',
    'veterinary',
    'vet',
    'medical',
    'urgent care',
    'sick pet',
    'donation'
  ];

  List<String> negativeWords = [
    'frustrated',
    'angry',
    'upset',
    'disappointed',
    'terrible',
    'horrible',
    'awful',
    'bad',
    'worst',
    'useless'
  ];

  // ==================== CALCULATE SCORES ====================
  double calculateScore(List<String> keywords, double weight) {
    double found = 0;
    for (String keyword in keywords) {
      if (fullText.contains(keyword)) found += 1.0;
    }
    return (found > 0) ? (found * weight).clamp(0.0, 1.0) : 0.0;
  }

  double criticalScore = calculateScore(criticalKeywords, 0.5);
  double urgencyScore = calculateScore(urgencyKeywords, 0.4);
  double impactScore = calculateScore(impactKeywords, 0.4);
  double businessScore = calculateScore(businessKeywords, 0.3);
  double negativeScore = calculateScore(negativeWords, 0.2);

  double finalScore = (criticalScore * 0.35) +
      (urgencyScore * 0.25) +
      (impactScore * 0.20) +
      (businessScore * 0.10) +
      (negativeScore * 0.10);

  // ==================== DETERMINE PRIORITY ====================
  String priority = finalScore >= 0.5 ? "HIGH" : "NORMAL";
  List<String> reasons = [];
  String recommendedAction = "Assign to standard queue.";

  if (priority == "HIGH") {
    if (criticalScore > 0) reasons.add("Critical keywords detected");
    if (urgencyScore > 0) reasons.add("Urgency indicated by user");
    if (impactScore > 0) reasons.add("Potential high impact");

    if (fullText.contains('payment')) {
      recommendedAction = "Escalate to Finance/Payment team.";
    } else if (fullText.contains('login')) {
      recommendedAction = "Check Auth services immediately.";
    } else {
      recommendedAction = "Assign to senior dev. Response < 2 hours.";
    }
  }

  return {
    'title': cleanTitle,
    'priority': priority,
    'score': (finalScore * 100).round(),
    'reason': reasons.isEmpty ? "Standard Ticket" : reasons.join(". "),
    'recommendedAction': recommendedAction,
  };
}

// Automatic FlutterFlow imports

import '/backend/backend.dart';

double returncartprice(double value) {
  return value * -1;
}

String fillRatePercent(
  int count,
  int maxCapacity,
) {
  if (maxCapacity <= 0) {
    return '0%';
  }
  final p = ((count / maxCapacity) * 100).round().clamp(0, 100);
  return '$p%';
}

double ratioPrc(
  int cap,
  int count,
) {
  if (cap <= 0) {
    return 0;
  }
  final p = ((count / cap) * 100).round().clamp(0, 100);
  return p / 100;
}

List<dynamic> eventsToJson(List<EventRecord>? eventsList) {
  if (eventsList == null) {
    return [];
  }

  return eventsList.map((event) {
    return {
      'id': event.reference.id,
      'type': event.type,
      'ville': event.ville,
      'date_debut': event.dateDebut != null
          ? '${event.dateDebut!.year.toString().padLeft(4, '0')}-${event.dateDebut!.month.toString().padLeft(2, '0')}-${event.dateDebut!.day.toString().padLeft(2, '0')}'
          : '',
    };
  }).toList();
}

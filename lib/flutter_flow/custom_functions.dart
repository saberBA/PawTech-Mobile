import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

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
      'type': event.type ?? '',
      'ville': event.ville ?? '',
      'date_debut': event.dateDebut != null
          ? '${event.dateDebut!.year.toString().padLeft(4, '0')}-${event.dateDebut!.month.toString().padLeft(2, '0')}-${event.dateDebut!.day.toString().padLeft(2, '0')}'
          : '',
    };
  }).toList();
}

/// Filter event documents to only the IDs returned by the recommendation API.
List<EventRecord> filterRecommendedEvents(
  List<EventRecord>? eventsList,
  List<String>? recommendationIds,
) {
  if (eventsList == null ||
      recommendationIds == null ||
      recommendationIds.isEmpty) {
    return [];
  }

  final ids = recommendationIds.map((id) => id.trim()).toSet();

  return eventsList.where((event) {
    return ids.contains(event.reference.id);
  }).toList();
}

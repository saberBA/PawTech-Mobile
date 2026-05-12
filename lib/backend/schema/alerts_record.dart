import 'dart:async';

import 'package:collection/collection.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pawtech_1/backend/backend.dart';
import 'package:pawtech_1/backend/schema/util/firestore_util.dart';
import 'package:pawtech_1/backend/schema/util/schema_util.dart';
import 'package:pawtech_1/backend/schema/enums/enums.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
import 'package:pawtech_1/index.dart';

class AlertsRecord extends FirestoreRecord {
  AlertsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "type" field.
  TypeAlert? _type;
  TypeAlert? get type => _type;
  bool hasType() => _type != null;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  bool hasMessage() => _message != null;

  // "priority" field.
  int? _priority;
  int get priority => _priority ?? 0;
  bool hasPriority() => _priority != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "station_Ref" field.
  DocumentReference? _stationRef;
  DocumentReference? get stationRef => _stationRef;
  bool hasStationRef() => _stationRef != null;

  void _initializeFields() {
    _type = snapshotData['type'] is TypeAlert
        ? snapshotData['type']
        : deserializeEnum<TypeAlert>(snapshotData['type']);
    _message = snapshotData['message'] as String?;
    _priority = castToType<int>(snapshotData['priority']);
    _status = snapshotData['status'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _stationRef = snapshotData['station_Ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('alerts');

  static Stream<AlertsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AlertsRecord.fromSnapshot(s));

  static Future<AlertsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AlertsRecord.fromSnapshot(s));

  static AlertsRecord fromSnapshot(DocumentSnapshot snapshot) => AlertsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AlertsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AlertsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AlertsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AlertsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAlertsRecordData({
  TypeAlert? type,
  String? message,
  int? priority,
  String? status,
  DateTime? date,
  DocumentReference? stationRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'type': type,
      'message': message,
      'priority': priority,
      'status': status,
      'date': date,
      'station_Ref': stationRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class AlertsRecordDocumentEquality implements Equality<AlertsRecord> {
  const AlertsRecordDocumentEquality();

  @override
  bool equals(AlertsRecord? e1, AlertsRecord? e2) {
    return e1?.type == e2?.type &&
        e1?.message == e2?.message &&
        e1?.priority == e2?.priority &&
        e1?.status == e2?.status &&
        e1?.date == e2?.date &&
        e1?.stationRef == e2?.stationRef;
  }

  @override
  int hash(AlertsRecord? e) => const ListEquality().hash(
      [e?.type, e?.message, e?.priority, e?.status, e?.date, e?.stationRef]);

  @override
  bool isValidKey(Object? o) => o is AlertsRecord;
}

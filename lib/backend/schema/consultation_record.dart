import 'dart:async';

import 'package:collection/collection.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pawtech_1/backend/backend.dart';
import 'package:pawtech_1/backend/schema/util/firestore_util.dart';

import 'package:pawtech_1/backend/schema/util/schema_util.dart';
import 'package:pawtech_1/backend/schema/enums/enums.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';

class ConsultationRecord extends FirestoreRecord {
  ConsultationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  DateTime? _dateconsultation;
  DateTime? get dateconsultation => _dateconsultation;
  bool hasDateconsultation() => _dateconsultation != null;

  String? _diagnostic;
  String get diagnostic => _diagnostic ?? '';
  bool hasDiagnostic() => _diagnostic != null;

  String? _traitement;
  String get traitement => _traitement ?? '';
  bool hasTraitement() => _traitement != null;

ConsultationType? _typeC;
  ConsultationType? get typeC => _typeC;
  bool hasTypeC() => _typeC != null;

  String? _vetRef;
  String get vetRef => _vetRef ?? '';
  bool hasVetRef() => _vetRef != null;

  void _initializeFields() {
    _dateconsultation = snapshotData['Dateconsultation'] as DateTime?;
    _diagnostic = snapshotData['Diagnostic'] as String?;
    _traitement = snapshotData['traitement'] as String?;
    _typeC = snapshotData['TypeC'] is ConsultationType
        ? snapshotData['TypeC']
        : deserializeEnum<ConsultationType>(snapshotData['TypeC']);
    _vetRef = snapshotData['vetRef'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('consultation');

  static Stream<ConsultationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ConsultationRecord.fromSnapshot(s));

  static Future<ConsultationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ConsultationRecord.fromSnapshot(s));

  static ConsultationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ConsultationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ConsultationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ConsultationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ConsultationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ConsultationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createConsultationRecordData({
  DateTime? dateconsultation,
  String? diagnostic,
  String? traitement,
  ConsultationType? typeC,
  String? vetRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Dateconsultation': dateconsultation,
      'Diagnostic': diagnostic,
      'traitement': traitement,
      'TypeC': typeC,
      'vetRef': vetRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class ConsultationRecordDocumentEquality
    implements Equality<ConsultationRecord> {
  const ConsultationRecordDocumentEquality();

  @override
  bool equals(ConsultationRecord? e1, ConsultationRecord? e2) {
    return e1?.dateconsultation == e2?.dateconsultation &&
        e1?.diagnostic == e2?.diagnostic &&
        e1?.traitement == e2?.traitement &&
        e1?.typeC == e2?.typeC &&
        e1?.vetRef == e2?.vetRef;
  }

  @override
  int hash(ConsultationRecord? e) => const ListEquality().hash(
      [e?.dateconsultation, e?.diagnostic, e?.traitement, e?.typeC, e?.vetRef]);

  @override
  bool isValidKey(Object? o) => o is ConsultationRecord;
}

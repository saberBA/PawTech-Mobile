import 'dart:async';

import 'package:collection/collection.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pawtech_1/backend/schema/util/firestore_util.dart';
import 'package:pawtech_1/backend/schema/util/schema_util.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';

import 'package:pawtech_1/backend/schema/enums/enums.dart';

class SuiviRecord extends FirestoreRecord {
  SuiviRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  String? _etat;
  String get etat => _etat ?? '';
  bool hasEtat() => _etat != null;

  String? _recommandation;
  String get recommandation => _recommandation ?? '';
  bool hasRecommandation() => _recommandation != null;

  DateTime? _prochaineVisite;
  DateTime? get prochaineVisite => _prochaineVisite;
  bool hasProchaineVisite() => _prochaineVisite != null;

  DocumentReference? _consultationRef;
  DocumentReference? get consultationRef => _consultationRef;
  bool hasConsultationRef() => _consultationRef != null;

  SuiviType? _type;
  SuiviType? get type => _type;
  bool hasType() => _type != null;

  void _initializeFields() {
    _etat = snapshotData['etat'] as String?;
    _recommandation = snapshotData['recommandation'] as String?;
    _prochaineVisite = snapshotData['prochaine_visite'] as DateTime?;
    _consultationRef = snapshotData['ConsultationRef'] as DocumentReference?;
    _type = snapshotData['type'] is SuiviType
        ? snapshotData['type']
        : deserializeEnum<SuiviType>(snapshotData['type']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('suivi');

  static Stream<SuiviRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SuiviRecord.fromSnapshot(s));

  static Future<SuiviRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SuiviRecord.fromSnapshot(s));

  static SuiviRecord fromSnapshot(DocumentSnapshot snapshot) => SuiviRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SuiviRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SuiviRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SuiviRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SuiviRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSuiviRecordData({
  String? etat,
  String? recommandation,
  DateTime? prochaineVisite,
  DocumentReference? consultationRef,
  SuiviType? type,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'etat': etat,
      'recommandation': recommandation,
      'prochaine_visite': prochaineVisite,
      'ConsultationRef': consultationRef,
      'type': type,
    }.withoutNulls,
  );

  return firestoreData;
}

class SuiviRecordDocumentEquality implements Equality<SuiviRecord> {
  const SuiviRecordDocumentEquality();

  @override
  bool equals(SuiviRecord? e1, SuiviRecord? e2) {
    return e1?.etat == e2?.etat &&
        e1?.recommandation == e2?.recommandation &&
        e1?.prochaineVisite == e2?.prochaineVisite &&
        e1?.consultationRef == e2?.consultationRef &&
        e1?.type == e2?.type;
  }

  @override
  int hash(SuiviRecord? e) => const ListEquality().hash([
        e?.etat,
        e?.recommandation,
        e?.prochaineVisite,
        e?.consultationRef,
        e?.type
      ]);

  @override
  bool isValidKey(Object? o) => o is SuiviRecord;
}

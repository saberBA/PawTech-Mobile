import 'dart:async';

import 'package:collection/collection.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pawtech_1/backend/schema/util/firestore_util.dart';
import 'package:pawtech_1/backend/schema/util/schema_util.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';

import 'package:pawtech_1/backend/schema/enums/enums.dart';

class VeterinaireRecord extends FirestoreRecord {
  VeterinaireRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  String? _nom;
  String get nom => _nom ?? '';
  bool hasNom() => _nom != null;

  String? _prenom;
  String get prenom => _prenom ?? '';
  bool hasPrenom() => _prenom != null;

  int? _numtel;
  int get numtel => _numtel ?? 0;
  bool hasNumtel() => _numtel != null;

  String? _disponibilte;
  String get disponibilte => _disponibilte ?? '';
  bool hasDisponibilte() => _disponibilte != null;

  String? _zone;
  String get zone => _zone ?? '';
  bool hasZone() => _zone != null;

  String? _mail;
  String get mail => _mail ?? '';
  bool hasMail() => _mail != null;

  void _initializeFields() {
    _nom = snapshotData['Nom'] as String?;
    _prenom = snapshotData['Prenom'] as String?;
    _numtel = castToType<int>(snapshotData['numtel']);
    _disponibilte = snapshotData['disponibilte'] as String?;
    _zone = snapshotData['zone'] as String?;
    _mail = snapshotData['mail'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('veterinaire');

  static Stream<VeterinaireRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VeterinaireRecord.fromSnapshot(s));

  static Future<VeterinaireRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VeterinaireRecord.fromSnapshot(s));

  static VeterinaireRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VeterinaireRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VeterinaireRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VeterinaireRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VeterinaireRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VeterinaireRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVeterinaireRecordData({
  String? nom,
  String? prenom,
  int? numtel,
  String? disponibilte,
  String? zone,
  String? mail,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nom': nom,
      'Prenom': prenom,
      'numtel': numtel,
      'disponibilte': disponibilte,
      'zone': zone,
      'mail': mail,
    }.withoutNulls,
  );

  return firestoreData;
}

class VeterinaireRecordDocumentEquality implements Equality<VeterinaireRecord> {
  const VeterinaireRecordDocumentEquality();

  @override
  bool equals(VeterinaireRecord? e1, VeterinaireRecord? e2) {
    return e1?.nom == e2?.nom &&
        e1?.prenom == e2?.prenom &&
        e1?.numtel == e2?.numtel &&
        e1?.disponibilte == e2?.disponibilte &&
        e1?.zone == e2?.zone &&
        e1?.mail == e2?.mail;
  }

  @override
  int hash(VeterinaireRecord? e) => const ListEquality()
      .hash([e?.nom, e?.prenom, e?.numtel, e?.disponibilte, e?.zone, e?.mail]);

  @override
  bool isValidKey(Object? o) => o is VeterinaireRecord;
}

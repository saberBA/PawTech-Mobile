import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// PawTech events
class EventRecord extends FirestoreRecord {
  EventRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "titre" field.
  String? _titre;
  String get titre => _titre ?? '';
  bool hasTitre() => _titre != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "date_debut" field.
  DateTime? _dateDebut;
  DateTime? get dateDebut => _dateDebut;
  bool hasDateDebut() => _dateDebut != null;

  // "date_fin" field.
  DateTime? _dateFin;
  DateTime? get dateFin => _dateFin;
  bool hasDateFin() => _dateFin != null;

  // "lieu" field.
  String? _lieu;
  String get lieu => _lieu ?? '';
  bool hasLieu() => _lieu != null;

  // "ville" field.
  String? _ville;
  String get ville => _ville ?? '';
  bool hasVille() => _ville != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "capacite_max" field.
  int? _capaciteMax;
  int get capaciteMax => _capaciteMax ?? 0;
  bool hasCapaciteMax() => _capaciteMax != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  void _initializeFields() {
    _titre = snapshotData['titre'] as String?;
    _type = snapshotData['type'] as String?;
    _dateDebut = snapshotData['date_debut'] as DateTime?;
    _dateFin = snapshotData['date_fin'] as DateTime?;
    _lieu = snapshotData['lieu'] as String?;
    _ville = snapshotData['ville'] as String?;
    _description = snapshotData['description'] as String?;
    _capaciteMax = castToType<int>(snapshotData['capacite_max']);
    _statut = snapshotData['statut'] as String?;
    _image = snapshotData['image'] as String?;
    _id = snapshotData['id'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('event');

  static Stream<EventRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventRecord.fromSnapshot(s));

  static Future<EventRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventRecord.fromSnapshot(s));

  static EventRecord fromSnapshot(DocumentSnapshot snapshot) => EventRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEventRecordData({
  String? titre,
  String? type,
  DateTime? dateDebut,
  DateTime? dateFin,
  String? lieu,
  String? ville,
  String? description,
  int? capaciteMax,
  String? statut,
  String? image,
  String? id,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'titre': titre,
      'type': type,
      'date_debut': dateDebut,
      'date_fin': dateFin,
      'lieu': lieu,
      'ville': ville,
      'description': description,
      'capacite_max': capaciteMax,
      'statut': statut,
      'image': image,
      'id': id,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventRecordDocumentEquality implements Equality<EventRecord> {
  const EventRecordDocumentEquality();

  @override
  bool equals(EventRecord? e1, EventRecord? e2) {
    return e1?.titre == e2?.titre &&
        e1?.type == e2?.type &&
        e1?.dateDebut == e2?.dateDebut &&
        e1?.dateFin == e2?.dateFin &&
        e1?.lieu == e2?.lieu &&
        e1?.ville == e2?.ville &&
        e1?.description == e2?.description &&
        e1?.capaciteMax == e2?.capaciteMax &&
        e1?.statut == e2?.statut &&
        e1?.image == e2?.image &&
        e1?.id == e2?.id;
  }

  @override
  int hash(EventRecord? e) => const ListEquality().hash([
        e?.titre,
        e?.type,
        e?.dateDebut,
        e?.dateFin,
        e?.lieu,
        e?.ville,
        e?.description,
        e?.capaciteMax,
        e?.statut,
        e?.image,
        e?.id
      ]);

  @override
  bool isValidKey(Object? o) => o is EventRecord;
}

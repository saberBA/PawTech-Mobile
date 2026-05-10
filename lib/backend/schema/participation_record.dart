import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ParticipationRecord extends FirestoreRecord {
  ParticipationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "date_participation" field.
  DateTime? _dateParticipation;
  DateTime? get dateParticipation => _dateParticipation;
  bool hasDateParticipation() => _dateParticipation != null;

  // "user_id" field.
  int? _userId;
  int get userId => _userId ?? 0;
  bool hasUserId() => _userId != null;

  // "event_id" field.
  int? _eventId;
  int get eventId => _eventId ?? 0;
  bool hasEventId() => _eventId != null;

  void _initializeFields() {
    _statut = snapshotData['statut'] as String?;
    _dateParticipation = snapshotData['date_participation'] as DateTime?;
    _userId = castToType<int>(snapshotData['user_id']);
    _eventId = castToType<int>(snapshotData['event_id']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Participation');

  static Stream<ParticipationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ParticipationRecord.fromSnapshot(s));

  static Future<ParticipationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ParticipationRecord.fromSnapshot(s));

  static ParticipationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ParticipationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ParticipationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ParticipationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ParticipationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ParticipationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createParticipationRecordData({
  String? statut,
  DateTime? dateParticipation,
  int? userId,
  int? eventId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'statut': statut,
      'date_participation': dateParticipation,
      'user_id': userId,
      'event_id': eventId,
    }.withoutNulls,
  );

  return firestoreData;
}

class ParticipationRecordDocumentEquality
    implements Equality<ParticipationRecord> {
  const ParticipationRecordDocumentEquality();

  @override
  bool equals(ParticipationRecord? e1, ParticipationRecord? e2) {
    return e1?.statut == e2?.statut &&
        e1?.dateParticipation == e2?.dateParticipation &&
        e1?.userId == e2?.userId &&
        e1?.eventId == e2?.eventId;
  }

  @override
  int hash(ParticipationRecord? e) => const ListEquality()
      .hash([e?.statut, e?.dateParticipation, e?.userId, e?.eventId]);

  @override
  bool isValidKey(Object? o) => o is ParticipationRecord;
}

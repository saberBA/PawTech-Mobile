import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Event participations.
class EventsParticipationsRecord extends FirestoreRecord {
  EventsParticipationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "date_participation" field.
  DateTime? _dateParticipation;
  DateTime? get dateParticipation => _dateParticipation;
  bool hasDateParticipation() => _dateParticipation != null;

  // "displayName" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "photoUrl" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _status = snapshotData['status'] as String?;
    _dateParticipation = snapshotData['date_participation'] as DateTime?;
    _displayName = snapshotData['displayName'] as String?;
    _email = snapshotData['email'] as String?;
    _photoUrl = snapshotData['photoUrl'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('events_participations')
          : FirebaseFirestore.instance.collectionGroup('events_participations');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('events_participations').doc(id);

  static Stream<EventsParticipationsRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => EventsParticipationsRecord.fromSnapshot(s));

  static Future<EventsParticipationsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => EventsParticipationsRecord.fromSnapshot(s));

  static EventsParticipationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EventsParticipationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventsParticipationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventsParticipationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventsParticipationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventsParticipationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEventsParticipationsRecordData({
  String? status,
  DateTime? dateParticipation,
  String? displayName,
  String? email,
  String? photoUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'status': status,
      'date_participation': dateParticipation,
      'displayName': displayName,
      'email': email,
      'photoUrl': photoUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventsParticipationsRecordDocumentEquality
    implements Equality<EventsParticipationsRecord> {
  const EventsParticipationsRecordDocumentEquality();

  @override
  bool equals(EventsParticipationsRecord? e1, EventsParticipationsRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.dateParticipation == e2?.dateParticipation &&
        e1?.displayName == e2?.displayName &&
        e1?.email == e2?.email &&
        e1?.photoUrl == e2?.photoUrl;
  }

  @override
  int hash(EventsParticipationsRecord? e) => const ListEquality().hash(
      [e?.status, e?.dateParticipation, e?.displayName, e?.email, e?.photoUrl]);

  @override
  bool isValidKey(Object? o) => o is EventsParticipationsRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// PawTech Event Guest
class GuestRecord extends FirestoreRecord {
  GuestRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "prenom" field.
  String? _prenom;
  String get prenom => _prenom ?? '';
  bool hasPrenom() => _prenom != null;

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  bool hasNom() => _nom != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  bool hasPhone() => _phone != null;

  // "organisation" field.
  String? _organisation;
  String get organisation => _organisation ?? '';
  bool hasOrganisation() => _organisation != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "event_id" field.
  int? _eventId;
  int get eventId => _eventId ?? 0;
  bool hasEventId() => _eventId != null;

  void _initializeFields() {
    _prenom = snapshotData['prenom'] as String?;
    _nom = snapshotData['nom'] as String?;
    _email = snapshotData['email'] as String?;
    _phone = snapshotData['phone'] as String?;
    _organisation = snapshotData['organisation'] as String?;
    _bio = snapshotData['bio'] as String?;
    _role = snapshotData['role'] as String?;
    _eventId = castToType<int>(snapshotData['event_id']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('guest');

  static Stream<GuestRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GuestRecord.fromSnapshot(s));

  static Future<GuestRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GuestRecord.fromSnapshot(s));

  static GuestRecord fromSnapshot(DocumentSnapshot snapshot) => GuestRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GuestRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GuestRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GuestRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GuestRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createGuestRecordData({
  String? prenom,
  String? nom,
  String? email,
  String? phone,
  String? organisation,
  String? bio,
  String? role,
  int? eventId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'prenom': prenom,
      'nom': nom,
      'email': email,
      'phone': phone,
      'organisation': organisation,
      'bio': bio,
      'role': role,
      'event_id': eventId,
    }.withoutNulls,
  );

  return firestoreData;
}

class GuestRecordDocumentEquality implements Equality<GuestRecord> {
  const GuestRecordDocumentEquality();

  @override
  bool equals(GuestRecord? e1, GuestRecord? e2) {
    return e1?.prenom == e2?.prenom &&
        e1?.nom == e2?.nom &&
        e1?.email == e2?.email &&
        e1?.phone == e2?.phone &&
        e1?.organisation == e2?.organisation &&
        e1?.bio == e2?.bio &&
        e1?.role == e2?.role &&
        e1?.eventId == e2?.eventId;
  }

  @override
  int hash(GuestRecord? e) => const ListEquality().hash([
        e?.prenom,
        e?.nom,
        e?.email,
        e?.phone,
        e?.organisation,
        e?.bio,
        e?.role,
        e?.eventId
      ]);

  @override
  bool isValidKey(Object? o) => o is GuestRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import 'package:pawtech_1/backend/schema/util/schema_util.dart';
import 'package:pawtech_1/backend/schema/enums/enums.dart';


import 'index.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';

class ObservationStationRecord extends FirestoreRecord {
  ObservationStationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "code" field.
  int? _code;
  int get code => _code ?? 0;
  bool hasCode() => _code != null;

  // "zone" field.
  String? _zone;
  String get zone => _zone ?? '';
  bool hasZone() => _zone != null;

  // "localisation" field.
  LatLng? _localisation;
  LatLng? get localisation => _localisation;
  bool hasLocalisation() => _localisation != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  void _initializeFields() {
    _code = castToType<int>(snapshotData['code']);
    _zone = snapshotData['zone'] as String?;
    _localisation = snapshotData['localisation'] as LatLng?;
    _statut = snapshotData['statut'] as String?;
    _name = snapshotData['name'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('observation_station');

  static Stream<ObservationStationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ObservationStationRecord.fromSnapshot(s));

  static Future<ObservationStationRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ObservationStationRecord.fromSnapshot(s));

  static ObservationStationRecord fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data();
    return ObservationStationRecord._(
      snapshot.reference,
      mapFromFirestore(data as Map<String, dynamic>? ?? {}),
    );
  }

  static ObservationStationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ObservationStationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ObservationStationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ObservationStationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createObservationStationRecordData({
  int? code,
  String? zone,
  LatLng? localisation,
  String? statut,
  String? name,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'code': code,
      'zone': zone,
      'localisation': localisation,
      'statut': statut,
      'name': name,
    }.withoutNulls,
  );

  return firestoreData;
}

class ObservationStationRecordDocumentEquality
    implements Equality<ObservationStationRecord> {
  const ObservationStationRecordDocumentEquality();

  @override
  bool equals(ObservationStationRecord? e1, ObservationStationRecord? e2) {
    return e1?.code == e2?.code &&
        e1?.zone == e2?.zone &&
        e1?.localisation == e2?.localisation &&
        e1?.statut == e2?.statut &&
        e1?.name == e2?.name;
  }

  @override
  int hash(ObservationStationRecord? e) => const ListEquality()
      .hash([e?.code, e?.zone, e?.localisation, e?.statut, e?.name]);

  @override
  bool isValidKey(Object? o) => o is ObservationStationRecord;
}

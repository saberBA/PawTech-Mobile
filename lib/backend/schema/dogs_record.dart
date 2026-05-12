import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import 'package:pawtech_1/backend/schema/util/schema_util.dart';


import 'index.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';

class DogsRecord extends FirestoreRecord {
  DogsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  bool hasAge() => _age != null;

  // "breed" field.
  String? _breed;
  String get breed => _breed ?? '';
  bool hasBreed() => _breed != null;

  // "gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;

  // "vaccinated" field.
  bool? _vaccinated;
  bool get vaccinated => _vaccinated ?? false;
  bool hasVaccinated() => _vaccinated != null;

  // "health_status" field.
  String? _healthStatus;
  String get healthStatus => _healthStatus ?? '';
  bool hasHealthStatus() => _healthStatus != null;

  // "adoption_status" field.
  String? _adoptionStatus;
  String get adoptionStatus => _adoptionStatus ?? '';
  bool hasAdoptionStatus() => _adoptionStatus != null;

  // "arrival_date" field.
  DateTime? _arrivalDate;
  DateTime? get arrivalDate => _arrivalDate;
  bool hasArrivalDate() => _arrivalDate != null;

  // "size" field.
  String? _size;
  String get size => _size ?? '';
  bool hasSize() => _size != null;

  // "weigth" field.
  double? _weigth;
  double get weigth => _weigth ?? 0.0;
  bool hasWeigth() => _weigth != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _age = castToType<int>(snapshotData['age']);
    _breed = snapshotData['breed'] as String?;
    _gender = snapshotData['gender'] as String?;
    _vaccinated = snapshotData['vaccinated'] as bool?;
    _healthStatus = snapshotData['health_status'] as String?;
    _adoptionStatus = snapshotData['adoption_status'] as String?;
    _arrivalDate = snapshotData['arrival_date'] as DateTime?;
    _size = snapshotData['size'] as String?;
    _weigth = castToType<double>(snapshotData['weigth']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('dogs');

  static Stream<DogsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DogsRecord.fromSnapshot(s));

  static Future<DogsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DogsRecord.fromSnapshot(s));

  static DogsRecord fromSnapshot(DocumentSnapshot snapshot) => DogsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DogsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DogsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DogsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DogsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDogsRecordData({
  String? name,
  int? age,
  String? breed,
  String? gender,
  bool? vaccinated,
  String? healthStatus,
  String? adoptionStatus,
  DateTime? arrivalDate,
  String? size,
  double? weigth,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'age': age,
      'breed': breed,
      'gender': gender,
      'vaccinated': vaccinated,
      'health_status': healthStatus,
      'adoption_status': adoptionStatus,
      'arrival_date': arrivalDate,
      'size': size,
      'weigth': weigth,
    }.withoutNulls,
  );

  return firestoreData;
}

class DogsRecordDocumentEquality implements Equality<DogsRecord> {
  const DogsRecordDocumentEquality();

  @override
  bool equals(DogsRecord? e1, DogsRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.age == e2?.age &&
        e1?.breed == e2?.breed &&
        e1?.gender == e2?.gender &&
        e1?.vaccinated == e2?.vaccinated &&
        e1?.healthStatus == e2?.healthStatus &&
        e1?.adoptionStatus == e2?.adoptionStatus &&
        e1?.arrivalDate == e2?.arrivalDate &&
        e1?.size == e2?.size &&
        e1?.weigth == e2?.weigth;
  }

  @override
  int hash(DogsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.age,
        e?.breed,
        e?.gender,
        e?.vaccinated,
        e?.healthStatus,
        e?.adoptionStatus,
        e?.arrivalDate,
        e?.size,
        e?.weigth
      ]);

  @override
  bool isValidKey(Object? o) => o is DogsRecord;
}

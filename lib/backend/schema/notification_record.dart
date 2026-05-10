import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationRecord extends FirestoreRecord {
  NotificationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "existingPriority" field.
  String? _existingPriority;
  String get existingPriority => _existingPriority ?? '';
  bool hasExistingPriority() => _existingPriority != null;

  // "calculatedPriority" field.
  String? _calculatedPriority;
  String get calculatedPriority => _calculatedPriority ?? '';
  bool hasCalculatedPriority() => _calculatedPriority != null;

  // "date_send" field.
  String? _dateSend;
  String get dateSend => _dateSend ?? '';
  bool hasDateSend() => _dateSend != null;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "urgencyPercentage" field.
  int? _urgencyPercentage;
  int get urgencyPercentage => _urgencyPercentage ?? 0;
  bool hasUrgencyPercentage() => _urgencyPercentage != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _description = snapshotData['description'] as String?;
    _status = snapshotData['status'] as String?;
    _existingPriority = snapshotData['existingPriority'] as String?;
    _calculatedPriority = snapshotData['calculatedPriority'] as String?;
    _dateSend = snapshotData['date_send'] as String?;
    _id = snapshotData['id'] as String?;
    _urgencyPercentage = castToType<int>(snapshotData['urgencyPercentage']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('notification');

  static Stream<NotificationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NotificationRecord.fromSnapshot(s));

  static Future<NotificationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NotificationRecord.fromSnapshot(s));

  static NotificationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNotificationRecordData({
  String? title,
  String? description,
  String? status,
  String? existingPriority,
  String? calculatedPriority,
  String? dateSend,
  String? id,
  int? urgencyPercentage,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'description': description,
      'status': status,
      'existingPriority': existingPriority,
      'calculatedPriority': calculatedPriority,
      'date_send': dateSend,
      'id': id,
      'urgencyPercentage': urgencyPercentage,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificationRecordDocumentEquality
    implements Equality<NotificationRecord> {
  const NotificationRecordDocumentEquality();

  @override
  bool equals(NotificationRecord? e1, NotificationRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.description == e2?.description &&
        e1?.status == e2?.status &&
        e1?.existingPriority == e2?.existingPriority &&
        e1?.calculatedPriority == e2?.calculatedPriority &&
        e1?.dateSend == e2?.dateSend &&
        e1?.id == e2?.id &&
        e1?.urgencyPercentage == e2?.urgencyPercentage;
  }

  @override
  int hash(NotificationRecord? e) => const ListEquality().hash([
        e?.title,
        e?.description,
        e?.status,
        e?.existingPriority,
        e?.calculatedPriority,
        e?.dateSend,
        e?.id,
        e?.urgencyPercentage
      ]);

  @override
  bool isValidKey(Object? o) => o is NotificationRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReclamationRecord extends FirestoreRecord {
  ReclamationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "Priority" field.
  String? _priority;
  String get priority => _priority ?? '';
  bool hasPriority() => _priority != null;

  // "Date_send" field.
  DateTime? _dateSend;
  DateTime? get dateSend => _dateSend;
  bool hasDateSend() => _dateSend != null;

  // "Type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  void _initializeFields() {
    _title = snapshotData['Title'] as String?;
    _description = snapshotData['Description'] as String?;
    _status = snapshotData['Status'] as String?;
    _priority = snapshotData['Priority'] as String?;
    _dateSend = snapshotData['Date_send'] as DateTime?;
    _type = snapshotData['Type'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Reclamation');

  static Stream<ReclamationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReclamationRecord.fromSnapshot(s));

  static Future<ReclamationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReclamationRecord.fromSnapshot(s));

  static ReclamationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReclamationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReclamationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReclamationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReclamationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReclamationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReclamationRecordData({
  String? title,
  String? description,
  String? status,
  String? priority,
  DateTime? dateSend,
  String? type,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Title': title,
      'Description': description,
      'Status': status,
      'Priority': priority,
      'Date_send': dateSend,
      'Type': type,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReclamationRecordDocumentEquality implements Equality<ReclamationRecord> {
  const ReclamationRecordDocumentEquality();

  @override
  bool equals(ReclamationRecord? e1, ReclamationRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.description == e2?.description &&
        e1?.status == e2?.status &&
        e1?.priority == e2?.priority &&
        e1?.dateSend == e2?.dateSend &&
        e1?.type == e2?.type;
  }

  @override
  int hash(ReclamationRecord? e) => const ListEquality().hash(
      [e?.title, e?.description, e?.status, e?.priority, e?.dateSend, e?.type]);

  @override
  bool isValidKey(Object? o) => o is ReclamationRecord;
}

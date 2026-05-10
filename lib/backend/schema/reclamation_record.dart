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

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "idu" field.
  DocumentReference? _idu;
  DocumentReference? get idu => _idu;
  bool hasIdu() => _idu != null;

  // "reply" field.
  String? _reply;
  String get reply => _reply ?? '';
  bool hasReply() => _reply != null;

  // "date_admin_reply" field.
  DateTime? _dateAdminReply;
  DateTime? get dateAdminReply => _dateAdminReply;
  bool hasDateAdminReply() => _dateAdminReply != null;

  // "phonenumber" field.
  int? _phonenumber;
  int get phonenumber => _phonenumber ?? 0;
  bool hasPhonenumber() => _phonenumber != null;

  void _initializeFields() {
    _title = snapshotData['Title'] as String?;
    _description = snapshotData['Description'] as String?;
    _status = snapshotData['Status'] as String?;
    _priority = snapshotData['Priority'] as String?;
    _dateSend = snapshotData['Date_send'] as DateTime?;
    _type = snapshotData['Type'] as String?;
    _id = snapshotData['id'] as String?;
    _idu = snapshotData['idu'] as DocumentReference?;
    _reply = snapshotData['reply'] as String?;
    _dateAdminReply = snapshotData['date_admin_reply'] as DateTime?;
    _phonenumber = castToType<int>(snapshotData['phonenumber']);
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
  String? id,
  DocumentReference? idu,
  String? reply,
  DateTime? dateAdminReply,
  int? phonenumber,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Title': title,
      'Description': description,
      'Status': status,
      'Priority': priority,
      'Date_send': dateSend,
      'Type': type,
      'id': id,
      'idu': idu,
      'reply': reply,
      'date_admin_reply': dateAdminReply,
      'phonenumber': phonenumber,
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
        e1?.type == e2?.type &&
        e1?.id == e2?.id &&
        e1?.idu == e2?.idu &&
        e1?.reply == e2?.reply &&
        e1?.dateAdminReply == e2?.dateAdminReply &&
        e1?.phonenumber == e2?.phonenumber;
  }

  @override
  int hash(ReclamationRecord? e) => const ListEquality().hash([
        e?.title,
        e?.description,
        e?.status,
        e?.priority,
        e?.dateSend,
        e?.type,
        e?.id,
        e?.idu,
        e?.reply,
        e?.dateAdminReply,
        e?.phonenumber
      ]);

  @override
  bool isValidKey(Object? o) => o is ReclamationRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PaymentsRecord extends FirestoreRecord {
  PaymentsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "payment_created_at" field.
  DateTime? _paymentCreatedAt;
  DateTime? get paymentCreatedAt => _paymentCreatedAt;
  bool hasPaymentCreatedAt() => _paymentCreatedAt != null;

  // "payment_description" field.
  String? _paymentDescription;
  String get paymentDescription => _paymentDescription ?? '';
  bool hasPaymentDescription() => _paymentDescription != null;

  // "payment_user" field.
  DocumentReference? _paymentUser;
  DocumentReference? get paymentUser => _paymentUser;
  bool hasPaymentUser() => _paymentUser != null;

  // "payment_transactionID" field.
  String? _paymentTransactionID;
  String get paymentTransactionID => _paymentTransactionID ?? '';
  bool hasPaymentTransactionID() => _paymentTransactionID != null;

  // "payment_status" field.
  String? _paymentStatus;
  String get paymentStatus => _paymentStatus ?? '';
  bool hasPaymentStatus() => _paymentStatus != null;

  // "payment_amount" field.
  double? _paymentAmount;
  double get paymentAmount => _paymentAmount ?? 0.0;
  bool hasPaymentAmount() => _paymentAmount != null;

  // "payment_receipt_url" field.
  String? _paymentReceiptUrl;
  String get paymentReceiptUrl => _paymentReceiptUrl ?? '';
  bool hasPaymentReceiptUrl() => _paymentReceiptUrl != null;

  // "payment_zakaz" field.
  DocumentReference? _paymentZakaz;
  DocumentReference? get paymentZakaz => _paymentZakaz;
  bool hasPaymentZakaz() => _paymentZakaz != null;

  void _initializeFields() {
    _paymentCreatedAt = snapshotData['payment_created_at'] as DateTime?;
    _paymentDescription = snapshotData['payment_description'] as String?;
    _paymentUser = snapshotData['payment_user'] as DocumentReference?;
    _paymentTransactionID = snapshotData['payment_transactionID'] as String?;
    _paymentStatus = snapshotData['payment_status'] as String?;
    _paymentAmount = castToType<double>(snapshotData['payment_amount']);
    _paymentReceiptUrl = snapshotData['payment_receipt_url'] as String?;
    _paymentZakaz = snapshotData['payment_zakaz'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Payments');

  static Stream<PaymentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PaymentsRecord.fromSnapshot(s));

  static Future<PaymentsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PaymentsRecord.fromSnapshot(s));

  static PaymentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PaymentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PaymentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PaymentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PaymentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PaymentsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPaymentsRecordData({
  DateTime? paymentCreatedAt,
  String? paymentDescription,
  DocumentReference? paymentUser,
  String? paymentTransactionID,
  String? paymentStatus,
  double? paymentAmount,
  String? paymentReceiptUrl,
  DocumentReference? paymentZakaz,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'payment_created_at': paymentCreatedAt,
      'payment_description': paymentDescription,
      'payment_user': paymentUser,
      'payment_transactionID': paymentTransactionID,
      'payment_status': paymentStatus,
      'payment_amount': paymentAmount,
      'payment_receipt_url': paymentReceiptUrl,
      'payment_zakaz': paymentZakaz,
    }.withoutNulls,
  );

  return firestoreData;
}

class PaymentsRecordDocumentEquality implements Equality<PaymentsRecord> {
  const PaymentsRecordDocumentEquality();

  @override
  bool equals(PaymentsRecord? e1, PaymentsRecord? e2) {
    return e1?.paymentCreatedAt == e2?.paymentCreatedAt &&
        e1?.paymentDescription == e2?.paymentDescription &&
        e1?.paymentUser == e2?.paymentUser &&
        e1?.paymentTransactionID == e2?.paymentTransactionID &&
        e1?.paymentStatus == e2?.paymentStatus &&
        e1?.paymentAmount == e2?.paymentAmount &&
        e1?.paymentReceiptUrl == e2?.paymentReceiptUrl &&
        e1?.paymentZakaz == e2?.paymentZakaz;
  }

  @override
  int hash(PaymentsRecord? e) => const ListEquality().hash([
        e?.paymentCreatedAt,
        e?.paymentDescription,
        e?.paymentUser,
        e?.paymentTransactionID,
        e?.paymentStatus,
        e?.paymentAmount,
        e?.paymentReceiptUrl,
        e?.paymentZakaz
      ]);

  @override
  bool isValidKey(Object? o) => o is PaymentsRecord;
}

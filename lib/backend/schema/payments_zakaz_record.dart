import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PaymentsZakazRecord extends FirestoreRecord {
  PaymentsZakazRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "zakaz" field.
  DocumentReference? _zakaz;
  DocumentReference? get zakaz => _zakaz;
  bool hasZakaz() => _zakaz != null;

  // "category" field.
  DocumentReference? _category;
  DocumentReference? get category => _category;
  bool hasCategory() => _category != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "date_creating" field.
  DateTime? _dateCreating;
  DateTime? get dateCreating => _dateCreating;
  bool hasDateCreating() => _dateCreating != null;

  // "check" field.
  bool? _check;
  bool get check => _check ?? false;
  bool hasCheck() => _check != null;

  // "publish" field.
  bool? _publish;
  bool get publish => _publish ?? false;
  bool hasPublish() => _publish != null;

  // "close" field.
  bool? _close;
  bool get close => _close ?? false;
  bool hasClose() => _close != null;

  // "zakazpayments" field.
  bool? _zakazpayments;
  bool get zakazpayments => _zakazpayments ?? false;
  bool hasZakazpayments() => _zakazpayments != null;

  // "otklikpayments" field.
  bool? _otklikpayments;
  bool get otklikpayments => _otklikpayments ?? false;
  bool hasOtklikpayments() => _otklikpayments != null;

  // "Link_payments" field.
  String? _linkPayments;
  String get linkPayments => _linkPayments ?? '';
  bool hasLinkPayments() => _linkPayments != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _zakaz = snapshotData['zakaz'] as DocumentReference?;
    _category = snapshotData['category'] as DocumentReference?;
    _price = castToType<double>(snapshotData['price']);
    _dateCreating = snapshotData['date_creating'] as DateTime?;
    _check = snapshotData['check'] as bool?;
    _publish = snapshotData['publish'] as bool?;
    _close = snapshotData['close'] as bool?;
    _zakazpayments = snapshotData['zakazpayments'] as bool?;
    _otklikpayments = snapshotData['otklikpayments'] as bool?;
    _linkPayments = snapshotData['Link_payments'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('paymentsZakaz');

  static Stream<PaymentsZakazRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PaymentsZakazRecord.fromSnapshot(s));

  static Future<PaymentsZakazRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PaymentsZakazRecord.fromSnapshot(s));

  static PaymentsZakazRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PaymentsZakazRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PaymentsZakazRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PaymentsZakazRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PaymentsZakazRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PaymentsZakazRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPaymentsZakazRecordData({
  DocumentReference? user,
  DocumentReference? zakaz,
  DocumentReference? category,
  double? price,
  DateTime? dateCreating,
  bool? check,
  bool? publish,
  bool? close,
  bool? zakazpayments,
  bool? otklikpayments,
  String? linkPayments,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'zakaz': zakaz,
      'category': category,
      'price': price,
      'date_creating': dateCreating,
      'check': check,
      'publish': publish,
      'close': close,
      'zakazpayments': zakazpayments,
      'otklikpayments': otklikpayments,
      'Link_payments': linkPayments,
    }.withoutNulls,
  );

  return firestoreData;
}

class PaymentsZakazRecordDocumentEquality
    implements Equality<PaymentsZakazRecord> {
  const PaymentsZakazRecordDocumentEquality();

  @override
  bool equals(PaymentsZakazRecord? e1, PaymentsZakazRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.zakaz == e2?.zakaz &&
        e1?.category == e2?.category &&
        e1?.price == e2?.price &&
        e1?.dateCreating == e2?.dateCreating &&
        e1?.check == e2?.check &&
        e1?.publish == e2?.publish &&
        e1?.close == e2?.close &&
        e1?.zakazpayments == e2?.zakazpayments &&
        e1?.otklikpayments == e2?.otklikpayments &&
        e1?.linkPayments == e2?.linkPayments;
  }

  @override
  int hash(PaymentsZakazRecord? e) => const ListEquality().hash([
        e?.user,
        e?.zakaz,
        e?.category,
        e?.price,
        e?.dateCreating,
        e?.check,
        e?.publish,
        e?.close,
        e?.zakazpayments,
        e?.otklikpayments,
        e?.linkPayments
      ]);

  @override
  bool isValidKey(Object? o) => o is PaymentsZakazRecord;
}

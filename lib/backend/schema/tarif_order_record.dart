import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TarifOrderRecord extends FirestoreRecord {
  TarifOrderRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "tarif" field.
  DocumentReference? _tarif;
  DocumentReference? get tarif => _tarif;
  bool hasTarif() => _tarif != null;

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  // "publish" field.
  bool? _publish;
  bool get publish => _publish ?? false;
  bool hasPublish() => _publish != null;

  // "deleted" field.
  bool? _deleted;
  bool get deleted => _deleted ?? false;
  bool hasDeleted() => _deleted != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "check" field.
  bool? _check;
  bool get check => _check ?? false;
  bool hasCheck() => _check != null;

  // "pro" field.
  bool? _pro;
  bool get pro => _pro ?? false;
  bool hasPro() => _pro != null;

  // "premium" field.
  bool? _premium;
  bool get premium => _premium ?? false;
  bool hasPremium() => _premium != null;

  void _initializeFields() {
    _user = snapshotData['user'] as DocumentReference?;
    _tarif = snapshotData['tarif'] as DocumentReference?;
    _data = snapshotData['data'] as DateTime?;
    _publish = snapshotData['publish'] as bool?;
    _deleted = snapshotData['deleted'] as bool?;
    _price = castToType<double>(snapshotData['price']);
    _check = snapshotData['check'] as bool?;
    _pro = snapshotData['pro'] as bool?;
    _premium = snapshotData['premium'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Tarif_order');

  static Stream<TarifOrderRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TarifOrderRecord.fromSnapshot(s));

  static Future<TarifOrderRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TarifOrderRecord.fromSnapshot(s));

  static TarifOrderRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TarifOrderRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TarifOrderRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TarifOrderRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TarifOrderRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TarifOrderRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTarifOrderRecordData({
  DocumentReference? user,
  DocumentReference? tarif,
  DateTime? data,
  bool? publish,
  bool? deleted,
  double? price,
  bool? check,
  bool? pro,
  bool? premium,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user': user,
      'tarif': tarif,
      'data': data,
      'publish': publish,
      'deleted': deleted,
      'price': price,
      'check': check,
      'pro': pro,
      'premium': premium,
    }.withoutNulls,
  );

  return firestoreData;
}

class TarifOrderRecordDocumentEquality implements Equality<TarifOrderRecord> {
  const TarifOrderRecordDocumentEquality();

  @override
  bool equals(TarifOrderRecord? e1, TarifOrderRecord? e2) {
    return e1?.user == e2?.user &&
        e1?.tarif == e2?.tarif &&
        e1?.data == e2?.data &&
        e1?.publish == e2?.publish &&
        e1?.deleted == e2?.deleted &&
        e1?.price == e2?.price &&
        e1?.check == e2?.check &&
        e1?.pro == e2?.pro &&
        e1?.premium == e2?.premium;
  }

  @override
  int hash(TarifOrderRecord? e) => const ListEquality().hash([
        e?.user,
        e?.tarif,
        e?.data,
        e?.publish,
        e?.deleted,
        e?.price,
        e?.check,
        e?.pro,
        e?.premium
      ]);

  @override
  bool isValidKey(Object? o) => o is TarifOrderRecord;
}

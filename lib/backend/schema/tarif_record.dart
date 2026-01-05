import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TarifRecord extends FirestoreRecord {
  TarifRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  bool hasQuantity() => _quantity != null;

  // "Link_payments" field.
  String? _linkPayments;
  String get linkPayments => _linkPayments ?? '';
  bool hasLinkPayments() => _linkPayments != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _price = castToType<double>(snapshotData['price']);
    _quantity = castToType<int>(snapshotData['quantity']);
    _linkPayments = snapshotData['Link_payments'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Tarif');

  static Stream<TarifRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TarifRecord.fromSnapshot(s));

  static Future<TarifRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TarifRecord.fromSnapshot(s));

  static TarifRecord fromSnapshot(DocumentSnapshot snapshot) => TarifRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TarifRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TarifRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TarifRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TarifRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTarifRecordData({
  String? name,
  double? price,
  int? quantity,
  String? linkPayments,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'price': price,
      'quantity': quantity,
      'Link_payments': linkPayments,
    }.withoutNulls,
  );

  return firestoreData;
}

class TarifRecordDocumentEquality implements Equality<TarifRecord> {
  const TarifRecordDocumentEquality();

  @override
  bool equals(TarifRecord? e1, TarifRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.price == e2?.price &&
        e1?.quantity == e2?.quantity &&
        e1?.linkPayments == e2?.linkPayments;
  }

  @override
  int hash(TarifRecord? e) => const ListEquality()
      .hash([e?.name, e?.price, e?.quantity, e?.linkPayments]);

  @override
  bool isValidKey(Object? o) => o is TarifRecord;
}

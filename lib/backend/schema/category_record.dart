import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategoryRecord extends FirestoreRecord {
  CategoryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  bool hasId() => _id != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "despcription" field.
  String? _despcription;
  String get despcription => _despcription ?? '';
  bool hasDespcription() => _despcription != null;

  // "user" field.
  bool? _user;
  bool get user => _user ?? false;
  bool hasUser() => _user != null;

  // "zakaz" field.
  bool? _zakaz;
  bool get zakaz => _zakaz ?? false;
  bool hasZakaz() => _zakaz != null;

  // "price_zakaz" field.
  double? _priceZakaz;
  double get priceZakaz => _priceZakaz ?? 0.0;
  bool hasPriceZakaz() => _priceZakaz != null;

  // "price_otklik" field.
  double? _priceOtklik;
  double get priceOtklik => _priceOtklik ?? 0.0;
  bool hasPriceOtklik() => _priceOtklik != null;

  // "Link_payments" field.
  String? _linkPayments;
  String get linkPayments => _linkPayments ?? '';
  bool hasLinkPayments() => _linkPayments != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _id = castToType<int>(snapshotData['id']);
    _image = snapshotData['image'] as String?;
    _despcription = snapshotData['despcription'] as String?;
    _user = snapshotData['user'] as bool?;
    _zakaz = snapshotData['zakaz'] as bool?;
    _priceZakaz = castToType<double>(snapshotData['price_zakaz']);
    _priceOtklik = castToType<double>(snapshotData['price_otklik']);
    _linkPayments = snapshotData['Link_payments'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Category');

  static Stream<CategoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CategoryRecord.fromSnapshot(s));

  static Future<CategoryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CategoryRecord.fromSnapshot(s));

  static CategoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CategoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CategoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CategoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CategoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CategoryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCategoryRecordData({
  String? name,
  int? id,
  String? image,
  String? despcription,
  bool? user,
  bool? zakaz,
  double? priceZakaz,
  double? priceOtklik,
  String? linkPayments,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'id': id,
      'image': image,
      'despcription': despcription,
      'user': user,
      'zakaz': zakaz,
      'price_zakaz': priceZakaz,
      'price_otklik': priceOtklik,
      'Link_payments': linkPayments,
    }.withoutNulls,
  );

  return firestoreData;
}

class CategoryRecordDocumentEquality implements Equality<CategoryRecord> {
  const CategoryRecordDocumentEquality();

  @override
  bool equals(CategoryRecord? e1, CategoryRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.id == e2?.id &&
        e1?.image == e2?.image &&
        e1?.despcription == e2?.despcription &&
        e1?.user == e2?.user &&
        e1?.zakaz == e2?.zakaz &&
        e1?.priceZakaz == e2?.priceZakaz &&
        e1?.priceOtklik == e2?.priceOtklik &&
        e1?.linkPayments == e2?.linkPayments;
  }

  @override
  int hash(CategoryRecord? e) => const ListEquality().hash([
        e?.name,
        e?.id,
        e?.image,
        e?.despcription,
        e?.user,
        e?.zakaz,
        e?.priceZakaz,
        e?.priceOtklik,
        e?.linkPayments
      ]);

  @override
  bool isValidKey(Object? o) => o is CategoryRecord;
}

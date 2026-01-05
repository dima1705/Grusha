import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SubCategoryRecord extends FirestoreRecord {
  SubCategoryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "sub_category" field.
  String? _subCategory;
  String get subCategory => _subCategory ?? '';
  bool hasSubCategory() => _subCategory != null;

  // "category_id" field.
  DocumentReference? _categoryId;
  DocumentReference? get categoryId => _categoryId;
  bool hasCategoryId() => _categoryId != null;

  void _initializeFields() {
    _subCategory = snapshotData['sub_category'] as String?;
    _categoryId = snapshotData['category_id'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('sub_category');

  static Stream<SubCategoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SubCategoryRecord.fromSnapshot(s));

  static Future<SubCategoryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SubCategoryRecord.fromSnapshot(s));

  static SubCategoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SubCategoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SubCategoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SubCategoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SubCategoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SubCategoryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSubCategoryRecordData({
  String? subCategory,
  DocumentReference? categoryId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'sub_category': subCategory,
      'category_id': categoryId,
    }.withoutNulls,
  );

  return firestoreData;
}

class SubCategoryRecordDocumentEquality implements Equality<SubCategoryRecord> {
  const SubCategoryRecordDocumentEquality();

  @override
  bool equals(SubCategoryRecord? e1, SubCategoryRecord? e2) {
    return e1?.subCategory == e2?.subCategory &&
        e1?.categoryId == e2?.categoryId;
  }

  @override
  int hash(SubCategoryRecord? e) =>
      const ListEquality().hash([e?.subCategory, e?.categoryId]);

  @override
  bool isValidKey(Object? o) => o is SubCategoryRecord;
}

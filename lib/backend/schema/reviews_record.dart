import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReviewsRecord extends FirestoreRecord {
  ReviewsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "desc" field.
  String? _desc;
  String get desc => _desc ?? '';
  bool hasDesc() => _desc != null;

  // "rate" field.
  int? _rate;
  int get rate => _rate ?? 0;
  bool hasRate() => _rate != null;

  // "creator_review" field.
  DocumentReference? _creatorReview;
  DocumentReference? get creatorReview => _creatorReview;
  bool hasCreatorReview() => _creatorReview != null;

  // "completed_by" field.
  DocumentReference? _completedBy;
  DocumentReference? get completedBy => _completedBy;
  bool hasCompletedBy() => _completedBy != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "zakaz_id" field.
  DocumentReference? _zakazId;
  DocumentReference? get zakazId => _zakazId;
  bool hasZakazId() => _zakazId != null;

  // "galery" field.
  List<String>? _galery;
  List<String> get galery => _galery ?? const [];
  bool hasGalery() => _galery != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _desc = snapshotData['desc'] as String?;
    _rate = castToType<int>(snapshotData['rate']);
    _creatorReview = snapshotData['creator_review'] as DocumentReference?;
    _completedBy = snapshotData['completed_by'] as DocumentReference?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _zakazId = snapshotData['zakaz_id'] as DocumentReference?;
    _galery = getDataList(snapshotData['galery']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reviews');

  static Stream<ReviewsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReviewsRecord.fromSnapshot(s));

  static Future<ReviewsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReviewsRecord.fromSnapshot(s));

  static ReviewsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReviewsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReviewsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReviewsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReviewsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReviewsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReviewsRecordData({
  String? title,
  String? desc,
  int? rate,
  DocumentReference? creatorReview,
  DocumentReference? completedBy,
  DateTime? createdAt,
  DocumentReference? zakazId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'desc': desc,
      'rate': rate,
      'creator_review': creatorReview,
      'completed_by': completedBy,
      'created_at': createdAt,
      'zakaz_id': zakazId,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReviewsRecordDocumentEquality implements Equality<ReviewsRecord> {
  const ReviewsRecordDocumentEquality();

  @override
  bool equals(ReviewsRecord? e1, ReviewsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.title == e2?.title &&
        e1?.desc == e2?.desc &&
        e1?.rate == e2?.rate &&
        e1?.creatorReview == e2?.creatorReview &&
        e1?.completedBy == e2?.completedBy &&
        e1?.createdAt == e2?.createdAt &&
        e1?.zakazId == e2?.zakazId &&
        listEquality.equals(e1?.galery, e2?.galery);
  }

  @override
  int hash(ReviewsRecord? e) => const ListEquality().hash([
        e?.title,
        e?.desc,
        e?.rate,
        e?.creatorReview,
        e?.completedBy,
        e?.createdAt,
        e?.zakazId,
        e?.galery
      ]);

  @override
  bool isValidKey(Object? o) => o is ReviewsRecord;
}

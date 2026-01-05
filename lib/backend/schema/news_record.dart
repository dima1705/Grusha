import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NewsRecord extends FirestoreRecord {
  NewsRecord._(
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

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "is_advice" field.
  bool? _isAdvice;
  bool get isAdvice => _isAdvice ?? false;
  bool hasIsAdvice() => _isAdvice != null;

  // "galery" field.
  List<String>? _galery;
  List<String> get galery => _galery ?? const [];
  bool hasGalery() => _galery != null;

  // "backgound_image" field.
  String? _backgoundImage;
  String get backgoundImage => _backgoundImage ?? '';
  bool hasBackgoundImage() => _backgoundImage != null;

  // "views" field.
  int? _views;
  int get views => _views ?? 0;
  bool hasViews() => _views != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _desc = snapshotData['desc'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _isAdvice = snapshotData['is_advice'] as bool?;
    _galery = getDataList(snapshotData['galery']);
    _backgoundImage = snapshotData['backgound_image'] as String?;
    _views = castToType<int>(snapshotData['views']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('news');

  static Stream<NewsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NewsRecord.fromSnapshot(s));

  static Future<NewsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NewsRecord.fromSnapshot(s));

  static NewsRecord fromSnapshot(DocumentSnapshot snapshot) => NewsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NewsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NewsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NewsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NewsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNewsRecordData({
  String? title,
  String? desc,
  DateTime? createdAt,
  bool? isAdvice,
  String? backgoundImage,
  int? views,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'desc': desc,
      'created_at': createdAt,
      'is_advice': isAdvice,
      'backgound_image': backgoundImage,
      'views': views,
    }.withoutNulls,
  );

  return firestoreData;
}

class NewsRecordDocumentEquality implements Equality<NewsRecord> {
  const NewsRecordDocumentEquality();

  @override
  bool equals(NewsRecord? e1, NewsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.title == e2?.title &&
        e1?.desc == e2?.desc &&
        e1?.createdAt == e2?.createdAt &&
        e1?.isAdvice == e2?.isAdvice &&
        listEquality.equals(e1?.galery, e2?.galery) &&
        e1?.backgoundImage == e2?.backgoundImage &&
        e1?.views == e2?.views;
  }

  @override
  int hash(NewsRecord? e) => const ListEquality().hash([
        e?.title,
        e?.desc,
        e?.createdAt,
        e?.isAdvice,
        e?.galery,
        e?.backgoundImage,
        e?.views
      ]);

  @override
  bool isValidKey(Object? o) => o is NewsRecord;
}

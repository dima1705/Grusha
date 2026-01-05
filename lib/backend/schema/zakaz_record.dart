import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ZakazRecord extends FirestoreRecord {
  ZakazRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "date_creating" field.
  DateTime? _dateCreating;
  DateTime? get dateCreating => _dateCreating;
  bool hasDateCreating() => _dateCreating != null;

  // "category" field.
  DocumentReference? _category;
  DocumentReference? get category => _category;
  bool hasCategory() => _category != null;

  // "creator" field.
  DocumentReference? _creator;
  DocumentReference? get creator => _creator;
  bool hasCreator() => _creator != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "start" field.
  DateTime? _start;
  DateTime? get start => _start;
  bool hasStart() => _start != null;

  // "finish" field.
  DateTime? _finish;
  DateTime? get finish => _finish;
  bool hasFinish() => _finish != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  bool hasImages() => _images != null;

  // "otklik" field.
  List<DocumentReference>? _otklik;
  List<DocumentReference> get otklik => _otklik ?? const [];
  bool hasOtklik() => _otklik != null;

  // "otdan" field.
  DocumentReference? _otdan;
  DocumentReference? get otdan => _otdan;
  bool hasOtdan() => _otdan != null;

  // "price" field.
  double? _price;
  double get price => _price ?? 0.0;
  bool hasPrice() => _price != null;

  // "priceOtklik" field.
  double? _priceOtklik;
  double get priceOtklik => _priceOtklik ?? 0.0;
  bool hasPriceOtklik() => _priceOtklik != null;

  // "payments" field.
  bool? _payments;
  bool get payments => _payments ?? false;
  bool hasPayments() => _payments != null;

  // "id" field.
  double? _id;
  double get id => _id ?? 0.0;
  bool hasId() => _id != null;

  // "paymentsZakaz" field.
  DocumentReference? _paymentsZakaz;
  DocumentReference? get paymentsZakaz => _paymentsZakaz;
  bool hasPaymentsZakaz() => _paymentsZakaz != null;

  // "oplativshie" field.
  List<DocumentReference>? _oplativshie;
  List<DocumentReference> get oplativshie => _oplativshie ?? const [];
  bool hasOplativshie() => _oplativshie != null;

  // "closed" field.
  bool? _closed;
  bool get closed => _closed ?? false;
  bool hasClosed() => _closed != null;

  // "waiting" field.
  bool? _waiting;
  bool get waiting => _waiting ?? false;
  bool hasWaiting() => _waiting != null;

  // "waitingPayments" field.
  bool? _waitingPayments;
  bool get waitingPayments => _waitingPayments ?? false;
  bool hasWaitingPayments() => _waitingPayments != null;

  // "sub_category" field.
  DocumentReference? _subCategory;
  DocumentReference? get subCategory => _subCategory;
  bool hasSubCategory() => _subCategory != null;

  // "name_contact" field.
  String? _nameContact;
  String get nameContact => _nameContact ?? '';
  bool hasNameContact() => _nameContact != null;

  // "email_contact" field.
  String? _emailContact;
  String get emailContact => _emailContact ?? '';
  bool hasEmailContact() => _emailContact != null;

  // "phone_contact" field.
  String? _phoneContact;
  String get phoneContact => _phoneContact ?? '';
  bool hasPhoneContact() => _phoneContact != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "start_of_work" field.
  String? _startOfWork;
  String get startOfWork => _startOfWork ?? '';
  bool hasStartOfWork() => _startOfWork != null;

  // "stage_of_work" field.
  String? _stageOfWork;
  String get stageOfWork => _stageOfWork ?? '';
  bool hasStageOfWork() => _stageOfWork != null;

  // "review" field.
  DocumentReference? _review;
  DocumentReference? get review => _review;
  bool hasReview() => _review != null;

  // "payments_for_responces" field.
  List<DocumentReference>? _paymentsForResponces;
  List<DocumentReference> get paymentsForResponces =>
      _paymentsForResponces ?? const [];
  bool hasPaymentsForResponces() => _paymentsForResponces != null;

  // "refunds" field.
  List<DocumentReference>? _refunds;
  List<DocumentReference> get refunds => _refunds ?? const [];
  bool hasRefunds() => _refunds != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _description = snapshotData['description'] as String?;
    _dateCreating = snapshotData['date_creating'] as DateTime?;
    _category = snapshotData['category'] as DocumentReference?;
    _creator = snapshotData['creator'] as DocumentReference?;
    _city = snapshotData['city'] as String?;
    _start = snapshotData['start'] as DateTime?;
    _finish = snapshotData['finish'] as DateTime?;
    _images = getDataList(snapshotData['images']);
    _otklik = getDataList(snapshotData['otklik']);
    _otdan = snapshotData['otdan'] as DocumentReference?;
    _price = castToType<double>(snapshotData['price']);
    _priceOtklik = castToType<double>(snapshotData['priceOtklik']);
    _payments = snapshotData['payments'] as bool?;
    _id = castToType<double>(snapshotData['id']);
    _paymentsZakaz = snapshotData['paymentsZakaz'] as DocumentReference?;
    _oplativshie = getDataList(snapshotData['oplativshie']);
    _closed = snapshotData['closed'] as bool?;
    _waiting = snapshotData['waiting'] as bool?;
    _waitingPayments = snapshotData['waitingPayments'] as bool?;
    _subCategory = snapshotData['sub_category'] as DocumentReference?;
    _nameContact = snapshotData['name_contact'] as String?;
    _emailContact = snapshotData['email_contact'] as String?;
    _phoneContact = snapshotData['phone_contact'] as String?;
    _status = snapshotData['status'] as String?;
    _startOfWork = snapshotData['start_of_work'] as String?;
    _stageOfWork = snapshotData['stage_of_work'] as String?;
    _review = snapshotData['review'] as DocumentReference?;
    _paymentsForResponces = getDataList(snapshotData['payments_for_responces']);
    _refunds = getDataList(snapshotData['refunds']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Zakaz');

  static Stream<ZakazRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ZakazRecord.fromSnapshot(s));

  static Future<ZakazRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ZakazRecord.fromSnapshot(s));

  static ZakazRecord fromSnapshot(DocumentSnapshot snapshot) => ZakazRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ZakazRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ZakazRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ZakazRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ZakazRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createZakazRecordData({
  String? name,
  String? description,
  DateTime? dateCreating,
  DocumentReference? category,
  DocumentReference? creator,
  String? city,
  DateTime? start,
  DateTime? finish,
  DocumentReference? otdan,
  double? price,
  double? priceOtklik,
  bool? payments,
  double? id,
  DocumentReference? paymentsZakaz,
  bool? closed,
  bool? waiting,
  bool? waitingPayments,
  DocumentReference? subCategory,
  String? nameContact,
  String? emailContact,
  String? phoneContact,
  String? status,
  String? startOfWork,
  String? stageOfWork,
  DocumentReference? review,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'description': description,
      'date_creating': dateCreating,
      'category': category,
      'creator': creator,
      'city': city,
      'start': start,
      'finish': finish,
      'otdan': otdan,
      'price': price,
      'priceOtklik': priceOtklik,
      'payments': payments,
      'id': id,
      'paymentsZakaz': paymentsZakaz,
      'closed': closed,
      'waiting': waiting,
      'waitingPayments': waitingPayments,
      'sub_category': subCategory,
      'name_contact': nameContact,
      'email_contact': emailContact,
      'phone_contact': phoneContact,
      'status': status,
      'start_of_work': startOfWork,
      'stage_of_work': stageOfWork,
      'review': review,
    }.withoutNulls,
  );

  return firestoreData;
}

class ZakazRecordDocumentEquality implements Equality<ZakazRecord> {
  const ZakazRecordDocumentEquality();

  @override
  bool equals(ZakazRecord? e1, ZakazRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.description == e2?.description &&
        e1?.dateCreating == e2?.dateCreating &&
        e1?.category == e2?.category &&
        e1?.creator == e2?.creator &&
        e1?.city == e2?.city &&
        e1?.start == e2?.start &&
        e1?.finish == e2?.finish &&
        listEquality.equals(e1?.images, e2?.images) &&
        listEquality.equals(e1?.otklik, e2?.otklik) &&
        e1?.otdan == e2?.otdan &&
        e1?.price == e2?.price &&
        e1?.priceOtklik == e2?.priceOtklik &&
        e1?.payments == e2?.payments &&
        e1?.id == e2?.id &&
        e1?.paymentsZakaz == e2?.paymentsZakaz &&
        listEquality.equals(e1?.oplativshie, e2?.oplativshie) &&
        e1?.closed == e2?.closed &&
        e1?.waiting == e2?.waiting &&
        e1?.waitingPayments == e2?.waitingPayments &&
        e1?.subCategory == e2?.subCategory &&
        e1?.nameContact == e2?.nameContact &&
        e1?.emailContact == e2?.emailContact &&
        e1?.phoneContact == e2?.phoneContact &&
        e1?.status == e2?.status &&
        e1?.startOfWork == e2?.startOfWork &&
        e1?.stageOfWork == e2?.stageOfWork &&
        e1?.review == e2?.review &&
        listEquality.equals(
            e1?.paymentsForResponces, e2?.paymentsForResponces) &&
        listEquality.equals(e1?.refunds, e2?.refunds);
  }

  @override
  int hash(ZakazRecord? e) => const ListEquality().hash([
        e?.name,
        e?.description,
        e?.dateCreating,
        e?.category,
        e?.creator,
        e?.city,
        e?.start,
        e?.finish,
        e?.images,
        e?.otklik,
        e?.otdan,
        e?.price,
        e?.priceOtklik,
        e?.payments,
        e?.id,
        e?.paymentsZakaz,
        e?.oplativshie,
        e?.closed,
        e?.waiting,
        e?.waitingPayments,
        e?.subCategory,
        e?.nameContact,
        e?.emailContact,
        e?.phoneContact,
        e?.status,
        e?.startOfWork,
        e?.stageOfWork,
        e?.review,
        e?.paymentsForResponces,
        e?.refunds
      ]);

  @override
  bool isValidKey(Object? o) => o is ZakazRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "Ispolnitel" field.
  bool? _ispolnitel;
  bool get ispolnitel => _ispolnitel ?? false;
  bool hasIspolnitel() => _ispolnitel != null;

  // "Zakazchik" field.
  bool? _zakazchik;
  bool get zakazchik => _zakazchik ?? false;
  bool hasZakazchik() => _zakazchik != null;

  // "payments" field.
  String? _payments;
  String get payments => _payments ?? '';
  bool hasPayments() => _payments != null;

  // "obrazovanie" field.
  String? _obrazovanie;
  String get obrazovanie => _obrazovanie ?? '';
  bool hasObrazovanie() => _obrazovanie != null;

  // "opit" field.
  String? _opit;
  String get opit => _opit ?? '';
  bool hasOpit() => _opit != null;

  // "company" field.
  String? _company;
  String get company => _company ?? '';
  bool hasCompany() => _company != null;

  // "dopolnitelno" field.
  String? _dopolnitelno;
  String get dopolnitelno => _dopolnitelno ?? '';
  bool hasDopolnitelno() => _dopolnitelno != null;

  // "predpochtenie" field.
  String? _predpochtenie;
  String get predpochtenie => _predpochtenie ?? '';
  bool hasPredpochtenie() => _predpochtenie != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  bool hasAddress() => _address != null;

  // "reting" field.
  double? _reting;
  double get reting => _reting ?? 0.0;
  bool hasReting() => _reting != null;

  // "category" field.
  DocumentReference? _category;
  DocumentReference? get category => _category;
  bool hasCategory() => _category != null;

  // "verification" field.
  bool? _verification;
  bool get verification => _verification ?? false;
  bool hasVerification() => _verification != null;

  // "tarif_pro" field.
  bool? _tarifPro;
  bool get tarifPro => _tarifPro ?? false;
  bool hasTarifPro() => _tarifPro != null;

  // "tarif_base" field.
  bool? _tarifBase;
  bool get tarifBase => _tarifBase ?? false;
  bool hasTarifBase() => _tarifBase != null;

  // "zakaz" field.
  List<DocumentReference>? _zakaz;
  List<DocumentReference> get zakaz => _zakaz ?? const [];
  bool hasZakaz() => _zakaz != null;

  // "userOtklik" field.
  List<DocumentReference>? _userOtklik;
  List<DocumentReference> get userOtklik => _userOtklik ?? const [];
  bool hasUserOtklik() => _userOtklik != null;

  // "docs" field.
  List<String>? _docs;
  List<String> get docs => _docs ?? const [];
  bool hasDocs() => _docs != null;

  // "tarif_premium" field.
  bool? _tarifPremium;
  bool get tarifPremium => _tarifPremium ?? false;
  bool hasTarifPremium() => _tarifPremium != null;

  // "admin" field.
  bool? _admin;
  bool get admin => _admin ?? false;
  bool hasAdmin() => _admin != null;

  // "privacy_policy" field.
  bool? _privacyPolicy;
  bool get privacyPolicy => _privacyPolicy ?? false;
  bool hasPrivacyPolicy() => _privacyPolicy != null;

  // "NumberIspol" field.
  List<DocumentReference>? _numberIspol;
  List<DocumentReference> get numberIspol => _numberIspol ?? const [];
  bool hasNumberIspol() => _numberIspol != null;

  // "NumberZakazchik" field.
  List<DocumentReference>? _numberZakazchik;
  List<DocumentReference> get numberZakazchik => _numberZakazchik ?? const [];
  bool hasNumberZakazchik() => _numberZakazchik != null;

  // "NumberVse" field.
  List<DocumentReference>? _numberVse;
  List<DocumentReference> get numberVse => _numberVse ?? const [];
  bool hasNumberVse() => _numberVse != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "noAnket" field.
  bool? _noAnket;
  bool get noAnket => _noAnket ?? false;
  bool hasNoAnket() => _noAnket != null;

  // "first_name" field.
  String? _firstName;
  String get firstName => _firstName ?? '';
  bool hasFirstName() => _firstName != null;

  // "last_name" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  bool hasLastName() => _lastName != null;

  // "sub_category" field.
  DocumentReference? _subCategory;
  DocumentReference? get subCategory => _subCategory;
  bool hasSubCategory() => _subCategory != null;

  // "Galery" field.
  List<String>? _galery;
  List<String> get galery => _galery ?? const [];
  bool hasGalery() => _galery != null;

  // "sub_categorys" field.
  List<DocumentReference>? _subCategorys;
  List<DocumentReference> get subCategorys => _subCategorys ?? const [];
  bool hasSubCategorys() => _subCategorys != null;

  // "favoriteIspol" field.
  List<DocumentReference>? _favoriteIspol;
  List<DocumentReference> get favoriteIspol => _favoriteIspol ?? const [];
  bool hasFavoriteIspol() => _favoriteIspol != null;

  // "cardToken" field.
  String? _cardToken;
  String get cardToken => _cardToken ?? '';
  bool hasCardToken() => _cardToken != null;

  // "cards" field.
  List<DocumentReference>? _cards;
  List<DocumentReference> get cards => _cards ?? const [];
  bool hasCards() => _cards != null;

  // "tarrif_plan" field.
  String? _tarrifPlan;
  String get tarrifPlan => _tarrifPlan ?? '';
  bool hasTarrifPlan() => _tarrifPlan != null;

  // "tarrif_plan_activated_at" field.
  DateTime? _tarrifPlanActivatedAt;
  DateTime? get tarrifPlanActivatedAt => _tarrifPlanActivatedAt;
  bool hasTarrifPlanActivatedAt() => _tarrifPlanActivatedAt != null;

  // "monthly_payment" field.
  DateTime? _monthlyPayment;
  DateTime? get monthlyPayment => _monthlyPayment;
  bool hasMonthlyPayment() => _monthlyPayment != null;

  // "year_payment" field.
  DateTime? _yearPayment;
  DateTime? get yearPayment => _yearPayment;
  bool hasYearPayment() => _yearPayment != null;

  // "subscription_status" field.
  String? _subscriptionStatus;
  String get subscriptionStatus => _subscriptionStatus ?? '';
  bool hasSubscriptionStatus() => _subscriptionStatus != null;

  // "free_period_days_left" field.
  int? _freePeriodDaysLeft;
  int get freePeriodDaysLeft => _freePeriodDaysLeft ?? 0;
  bool hasFreePeriodDaysLeft() => _freePeriodDaysLeft != null;

  // "free_period_active" field.
  bool? _freePeriodActive;
  bool get freePeriodActive => _freePeriodActive ?? false;
  bool hasFreePeriodActive() => _freePeriodActive != null;

  // "free_period_last_updated" field.
  DateTime? _freePeriodLastUpdated;
  DateTime? get freePeriodLastUpdated => _freePeriodLastUpdated;
  bool hasFreePeriodLastUpdated() => _freePeriodLastUpdated != null;

  // "subscription_last_check" field.
  DateTime? _subscriptionLastCheck;
  DateTime? get subscriptionLastCheck => _subscriptionLastCheck;
  bool hasSubscriptionLastCheck() => _subscriptionLastCheck != null;

  // "user_payments" field.
  List<DocumentReference>? _userPayments;
  List<DocumentReference> get userPayments => _userPayments ?? const [];
  bool hasUserPayments() => _userPayments != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _ispolnitel = snapshotData['Ispolnitel'] as bool?;
    _zakazchik = snapshotData['Zakazchik'] as bool?;
    _payments = snapshotData['payments'] as String?;
    _obrazovanie = snapshotData['obrazovanie'] as String?;
    _opit = snapshotData['opit'] as String?;
    _company = snapshotData['company'] as String?;
    _dopolnitelno = snapshotData['dopolnitelno'] as String?;
    _predpochtenie = snapshotData['predpochtenie'] as String?;
    _address = snapshotData['address'] as String?;
    _reting = castToType<double>(snapshotData['reting']);
    _category = snapshotData['category'] as DocumentReference?;
    _verification = snapshotData['verification'] as bool?;
    _tarifPro = snapshotData['tarif_pro'] as bool?;
    _tarifBase = snapshotData['tarif_base'] as bool?;
    _zakaz = getDataList(snapshotData['zakaz']);
    _userOtklik = getDataList(snapshotData['userOtklik']);
    _docs = getDataList(snapshotData['docs']);
    _tarifPremium = snapshotData['tarif_premium'] as bool?;
    _admin = snapshotData['admin'] as bool?;
    _privacyPolicy = snapshotData['privacy_policy'] as bool?;
    _numberIspol = getDataList(snapshotData['NumberIspol']);
    _numberZakazchik = getDataList(snapshotData['NumberZakazchik']);
    _numberVse = getDataList(snapshotData['NumberVse']);
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _noAnket = snapshotData['noAnket'] as bool?;
    _firstName = snapshotData['first_name'] as String?;
    _lastName = snapshotData['last_name'] as String?;
    _subCategory = snapshotData['sub_category'] as DocumentReference?;
    _galery = getDataList(snapshotData['Galery']);
    _subCategorys = getDataList(snapshotData['sub_categorys']);
    _favoriteIspol = getDataList(snapshotData['favoriteIspol']);
    _cardToken = snapshotData['cardToken'] as String?;
    _cards = getDataList(snapshotData['cards']);
    _tarrifPlan = snapshotData['tarrif_plan'] as String?;
    _tarrifPlanActivatedAt =
        snapshotData['tarrif_plan_activated_at'] as DateTime?;
    _monthlyPayment = snapshotData['monthly_payment'] as DateTime?;
    _yearPayment = snapshotData['year_payment'] as DateTime?;
    _subscriptionStatus = snapshotData['subscription_status'] as String?;
    _freePeriodDaysLeft =
        castToType<int>(snapshotData['free_period_days_left']);
    _freePeriodActive = snapshotData['free_period_active'] as bool?;
    _freePeriodLastUpdated =
        snapshotData['free_period_last_updated'] as DateTime?;
    _subscriptionLastCheck =
        snapshotData['subscription_last_check'] as DateTime?;
    _userPayments = getDataList(snapshotData['user_payments']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  bool? ispolnitel,
  bool? zakazchik,
  String? payments,
  String? obrazovanie,
  String? opit,
  String? company,
  String? dopolnitelno,
  String? predpochtenie,
  String? address,
  double? reting,
  DocumentReference? category,
  bool? verification,
  bool? tarifPro,
  bool? tarifBase,
  bool? tarifPremium,
  bool? admin,
  bool? privacyPolicy,
  String? displayName,
  String? photoUrl,
  bool? noAnket,
  String? firstName,
  String? lastName,
  DocumentReference? subCategory,
  String? cardToken,
  String? tarrifPlan,
  DateTime? tarrifPlanActivatedAt,
  DateTime? monthlyPayment,
  DateTime? yearPayment,
  String? subscriptionStatus,
  int? freePeriodDaysLeft,
  bool? freePeriodActive,
  DateTime? freePeriodLastUpdated,
  DateTime? subscriptionLastCheck,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'Ispolnitel': ispolnitel,
      'Zakazchik': zakazchik,
      'payments': payments,
      'obrazovanie': obrazovanie,
      'opit': opit,
      'company': company,
      'dopolnitelno': dopolnitelno,
      'predpochtenie': predpochtenie,
      'address': address,
      'reting': reting,
      'category': category,
      'verification': verification,
      'tarif_pro': tarifPro,
      'tarif_base': tarifBase,
      'tarif_premium': tarifPremium,
      'admin': admin,
      'privacy_policy': privacyPolicy,
      'display_name': displayName,
      'photo_url': photoUrl,
      'noAnket': noAnket,
      'first_name': firstName,
      'last_name': lastName,
      'sub_category': subCategory,
      'cardToken': cardToken,
      'tarrif_plan': tarrifPlan,
      'tarrif_plan_activated_at': tarrifPlanActivatedAt,
      'monthly_payment': monthlyPayment,
      'year_payment': yearPayment,
      'subscription_status': subscriptionStatus,
      'free_period_days_left': freePeriodDaysLeft,
      'free_period_active': freePeriodActive,
      'free_period_last_updated': freePeriodLastUpdated,
      'subscription_last_check': subscriptionLastCheck,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.ispolnitel == e2?.ispolnitel &&
        e1?.zakazchik == e2?.zakazchik &&
        e1?.payments == e2?.payments &&
        e1?.obrazovanie == e2?.obrazovanie &&
        e1?.opit == e2?.opit &&
        e1?.company == e2?.company &&
        e1?.dopolnitelno == e2?.dopolnitelno &&
        e1?.predpochtenie == e2?.predpochtenie &&
        e1?.address == e2?.address &&
        e1?.reting == e2?.reting &&
        e1?.category == e2?.category &&
        e1?.verification == e2?.verification &&
        e1?.tarifPro == e2?.tarifPro &&
        e1?.tarifBase == e2?.tarifBase &&
        listEquality.equals(e1?.zakaz, e2?.zakaz) &&
        listEquality.equals(e1?.userOtklik, e2?.userOtklik) &&
        listEquality.equals(e1?.docs, e2?.docs) &&
        e1?.tarifPremium == e2?.tarifPremium &&
        e1?.admin == e2?.admin &&
        e1?.privacyPolicy == e2?.privacyPolicy &&
        listEquality.equals(e1?.numberIspol, e2?.numberIspol) &&
        listEquality.equals(e1?.numberZakazchik, e2?.numberZakazchik) &&
        listEquality.equals(e1?.numberVse, e2?.numberVse) &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.noAnket == e2?.noAnket &&
        e1?.firstName == e2?.firstName &&
        e1?.lastName == e2?.lastName &&
        e1?.subCategory == e2?.subCategory &&
        listEquality.equals(e1?.galery, e2?.galery) &&
        listEquality.equals(e1?.subCategorys, e2?.subCategorys) &&
        listEquality.equals(e1?.favoriteIspol, e2?.favoriteIspol) &&
        e1?.cardToken == e2?.cardToken &&
        listEquality.equals(e1?.cards, e2?.cards) &&
        e1?.tarrifPlan == e2?.tarrifPlan &&
        e1?.tarrifPlanActivatedAt == e2?.tarrifPlanActivatedAt &&
        e1?.monthlyPayment == e2?.monthlyPayment &&
        e1?.yearPayment == e2?.yearPayment &&
        e1?.subscriptionStatus == e2?.subscriptionStatus &&
        e1?.freePeriodDaysLeft == e2?.freePeriodDaysLeft &&
        e1?.freePeriodActive == e2?.freePeriodActive &&
        e1?.freePeriodLastUpdated == e2?.freePeriodLastUpdated &&
        e1?.subscriptionLastCheck == e2?.subscriptionLastCheck &&
        listEquality.equals(e1?.userPayments, e2?.userPayments);
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.ispolnitel,
        e?.zakazchik,
        e?.payments,
        e?.obrazovanie,
        e?.opit,
        e?.company,
        e?.dopolnitelno,
        e?.predpochtenie,
        e?.address,
        e?.reting,
        e?.category,
        e?.verification,
        e?.tarifPro,
        e?.tarifBase,
        e?.zakaz,
        e?.userOtklik,
        e?.docs,
        e?.tarifPremium,
        e?.admin,
        e?.privacyPolicy,
        e?.numberIspol,
        e?.numberZakazchik,
        e?.numberVse,
        e?.displayName,
        e?.photoUrl,
        e?.noAnket,
        e?.firstName,
        e?.lastName,
        e?.subCategory,
        e?.galery,
        e?.subCategorys,
        e?.favoriteIspol,
        e?.cardToken,
        e?.cards,
        e?.tarrifPlan,
        e?.tarrifPlanActivatedAt,
        e?.monthlyPayment,
        e?.yearPayment,
        e?.subscriptionStatus,
        e?.freePeriodDaysLeft,
        e?.freePeriodActive,
        e?.freePeriodLastUpdated,
        e?.subscriptionLastCheck,
        e?.userPayments
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}

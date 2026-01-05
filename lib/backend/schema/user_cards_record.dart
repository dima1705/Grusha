import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserCardsRecord extends FirestoreRecord {
  UserCardsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "card_number" field.
  String? _cardNumber;
  String get cardNumber => _cardNumber ?? '';
  bool hasCardNumber() => _cardNumber != null;

  // "card_exp_month" field.
  String? _cardExpMonth;
  String get cardExpMonth => _cardExpMonth ?? '';
  bool hasCardExpMonth() => _cardExpMonth != null;

  // "card_exp_year" field.
  String? _cardExpYear;
  String get cardExpYear => _cardExpYear ?? '';
  bool hasCardExpYear() => _cardExpYear != null;

  // "card_token" field.
  String? _cardToken;
  String get cardToken => _cardToken ?? '';
  bool hasCardToken() => _cardToken != null;

  // "card_holder" field.
  String? _cardHolder;
  String get cardHolder => _cardHolder ?? '';
  bool hasCardHolder() => _cardHolder != null;

  // "card_user" field.
  DocumentReference? _cardUser;
  DocumentReference? get cardUser => _cardUser;
  bool hasCardUser() => _cardUser != null;

  // "card_brand" field.
  String? _cardBrand;
  String get cardBrand => _cardBrand ?? '';
  bool hasCardBrand() => _cardBrand != null;

  void _initializeFields() {
    _cardNumber = snapshotData['card_number'] as String?;
    _cardExpMonth = snapshotData['card_exp_month'] as String?;
    _cardExpYear = snapshotData['card_exp_year'] as String?;
    _cardToken = snapshotData['card_token'] as String?;
    _cardHolder = snapshotData['card_holder'] as String?;
    _cardUser = snapshotData['card_user'] as DocumentReference?;
    _cardBrand = snapshotData['card_brand'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('userCards');

  static Stream<UserCardsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserCardsRecord.fromSnapshot(s));

  static Future<UserCardsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserCardsRecord.fromSnapshot(s));

  static UserCardsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserCardsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserCardsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserCardsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserCardsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserCardsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserCardsRecordData({
  String? cardNumber,
  String? cardExpMonth,
  String? cardExpYear,
  String? cardToken,
  String? cardHolder,
  DocumentReference? cardUser,
  String? cardBrand,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'card_number': cardNumber,
      'card_exp_month': cardExpMonth,
      'card_exp_year': cardExpYear,
      'card_token': cardToken,
      'card_holder': cardHolder,
      'card_user': cardUser,
      'card_brand': cardBrand,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserCardsRecordDocumentEquality implements Equality<UserCardsRecord> {
  const UserCardsRecordDocumentEquality();

  @override
  bool equals(UserCardsRecord? e1, UserCardsRecord? e2) {
    return e1?.cardNumber == e2?.cardNumber &&
        e1?.cardExpMonth == e2?.cardExpMonth &&
        e1?.cardExpYear == e2?.cardExpYear &&
        e1?.cardToken == e2?.cardToken &&
        e1?.cardHolder == e2?.cardHolder &&
        e1?.cardUser == e2?.cardUser &&
        e1?.cardBrand == e2?.cardBrand;
  }

  @override
  int hash(UserCardsRecord? e) => const ListEquality().hash([
        e?.cardNumber,
        e?.cardExpMonth,
        e?.cardExpYear,
        e?.cardToken,
        e?.cardHolder,
        e?.cardUser,
        e?.cardBrand
      ]);

  @override
  bool isValidKey(Object? o) => o is UserCardsRecord;
}

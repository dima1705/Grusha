import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _admin = prefs.getString('ff_admin')?.ref ?? _admin;
    });
    _safeInit(() {
      _categoryVrach =
          prefs.getString('ff_categoryVrach')?.ref ?? _categoryVrach;
    });
    _safeInit(() {
      _categoryMedsestra =
          prefs.getString('ff_categoryMedsestra')?.ref ?? _categoryMedsestra;
    });
    _safeInit(() {
      _email2 = prefs.getString('ff_email2') ?? _email2;
    });
    _safeInit(() {
      _password3 = prefs.getString('ff_password3') ?? _password3;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _Email = '';
  String get Email => _Email;
  set Email(String value) {
    _Email = value;
  }

  String _password = '';
  String get password => _password;
  set password(String value) {
    _password = value;
  }

  String _password2 = '';
  String get password2 => _password2;
  set password2(String value) {
    _password2 = value;
  }

  String _image = '';
  String get image => _image;
  set image(String value) {
    _image = value;
  }

  String _Familiya = '';
  String get Familiya => _Familiya;
  set Familiya(String value) {
    _Familiya = value;
  }

  String _imya = '';
  String get imya => _imya;
  set imya(String value) {
    _imya = value;
  }

  String _Categoriya = '';
  String get Categoriya => _Categoriya;
  set Categoriya(String value) {
    _Categoriya = value;
  }

  String _SposobOplati = '';
  String get SposobOplati => _SposobOplati;
  set SposobOplati(String value) {
    _SposobOplati = value;
  }

  String _Obrazovanie = '';
  String get Obrazovanie => _Obrazovanie;
  set Obrazovanie(String value) {
    _Obrazovanie = value;
  }

  String _Opit = '';
  String get Opit => _Opit;
  set Opit(String value) {
    _Opit = value;
  }

  String _Adres = '';
  String get Adres => _Adres;
  set Adres(String value) {
    _Adres = value;
  }

  String _DopInfa = '';
  String get DopInfa => _DopInfa;
  set DopInfa(String value) {
    _DopInfa = value;
  }

  String _Predpochtenie = '';
  String get Predpochtenie => _Predpochtenie;
  set Predpochtenie(String value) {
    _Predpochtenie = value;
  }

  bool _Zakazchik = true;
  bool get Zakazchik => _Zakazchik;
  set Zakazchik(bool value) {
    _Zakazchik = value;
  }

  bool _Ispolnitel = false;
  bool get Ispolnitel => _Ispolnitel;
  set Ispolnitel(bool value) {
    _Ispolnitel = value;
  }

  String _userDiet = '';
  String get userDiet => _userDiet;
  set userDiet(String value) {
    _userDiet = value;
  }

  List<String> _userAllergens = [];
  List<String> get userAllergens => _userAllergens;
  set userAllergens(List<String> value) {
    _userAllergens = value;
  }

  void addToUserAllergens(String value) {
    userAllergens.add(value);
  }

  void removeFromUserAllergens(String value) {
    userAllergens.remove(value);
  }

  void removeAtIndexFromUserAllergens(int index) {
    userAllergens.removeAt(index);
  }

  void updateUserAllergensAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    userAllergens[index] = updateFn(_userAllergens[index]);
  }

  void insertAtIndexInUserAllergens(int index, String value) {
    userAllergens.insert(index, value);
  }

  List<String> _userIngredientDislikes = [];
  List<String> get userIngredientDislikes => _userIngredientDislikes;
  set userIngredientDislikes(List<String> value) {
    _userIngredientDislikes = value;
  }

  void addToUserIngredientDislikes(String value) {
    userIngredientDislikes.add(value);
  }

  void removeFromUserIngredientDislikes(String value) {
    userIngredientDislikes.remove(value);
  }

  void removeAtIndexFromUserIngredientDislikes(int index) {
    userIngredientDislikes.removeAt(index);
  }

  void updateUserIngredientDislikesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    userIngredientDislikes[index] = updateFn(_userIngredientDislikes[index]);
  }

  void insertAtIndexInUserIngredientDislikes(int index, String value) {
    userIngredientDislikes.insert(index, value);
  }

  DocumentReference? _Category;
  DocumentReference? get Category => _Category;
  set Category(DocumentReference? value) {
    _Category = value;
  }

  DocumentReference? _filterCategory;
  DocumentReference? get filterCategory => _filterCategory;
  set filterCategory(DocumentReference? value) {
    _filterCategory = value;
  }

  DocumentReference? _filterCategoryUser;
  DocumentReference? get filterCategoryUser => _filterCategoryUser;
  set filterCategoryUser(DocumentReference? value) {
    _filterCategoryUser = value;
  }

  double _categoryPriceZakaz = 0.0;
  double get categoryPriceZakaz => _categoryPriceZakaz;
  set categoryPriceZakaz(double value) {
    _categoryPriceZakaz = value;
  }

  double _categoryPriceOtklik = 0.0;
  double get categoryPriceOtklik => _categoryPriceOtklik;
  set categoryPriceOtklik(double value) {
    _categoryPriceOtklik = value;
  }

  DocumentReference? _admin;
  DocumentReference? get admin => _admin;
  set admin(DocumentReference? value) {
    _admin = value;
    value != null
        ? prefs.setString('ff_admin', value.path)
        : prefs.remove('ff_admin');
  }

  DocumentReference? _categoryVrach =
      FirebaseFirestore.instance.doc('/Category/HKfG2rQoWVpAIOM9GZMp');
  DocumentReference? get categoryVrach => _categoryVrach;
  set categoryVrach(DocumentReference? value) {
    _categoryVrach = value;
    value != null
        ? prefs.setString('ff_categoryVrach', value.path)
        : prefs.remove('ff_categoryVrach');
  }

  DocumentReference? _categoryMedsestra =
      FirebaseFirestore.instance.doc('/Category/M5mKRlG1OwAnhzQeEHxu');
  DocumentReference? get categoryMedsestra => _categoryMedsestra;
  set categoryMedsestra(DocumentReference? value) {
    _categoryMedsestra = value;
    value != null
        ? prefs.setString('ff_categoryMedsestra', value.path)
        : prefs.remove('ff_categoryMedsestra');
  }

  String _email2 = '';
  String get email2 => _email2;
  set email2(String value) {
    _email2 = value;
    prefs.setString('ff_email2', value);
  }

  String _password3 = '';
  String get password3 => _password3;
  set password3(String value) {
    _password3 = value;
    prefs.setString('ff_password3', value);
  }

  bool _isBuyer = true;
  bool get isBuyer => _isBuyer;
  set isBuyer(bool value) {
    _isBuyer = value;
  }

  DocumentReference? _Categoryy;
  DocumentReference? get Categoryy => _Categoryy;
  set Categoryy(DocumentReference? value) {
    _Categoryy = value;
  }

  List<DocumentReference> _subCategorys = [];
  List<DocumentReference> get subCategorys => _subCategorys;
  set subCategorys(List<DocumentReference> value) {
    _subCategorys = value;
  }

  void addToSubCategorys(DocumentReference value) {
    subCategorys.add(value);
  }

  void removeFromSubCategorys(DocumentReference value) {
    subCategorys.remove(value);
  }

  void removeAtIndexFromSubCategorys(int index) {
    subCategorys.removeAt(index);
  }

  void updateSubCategorysAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    subCategorys[index] = updateFn(_subCategorys[index]);
  }

  void insertAtIndexInSubCategorys(int index, DocumentReference value) {
    subCategorys.insert(index, value);
  }

  List<DocumentReference> _subCategoryForZayavki = [];
  List<DocumentReference> get subCategoryForZayavki => _subCategoryForZayavki;
  set subCategoryForZayavki(List<DocumentReference> value) {
    _subCategoryForZayavki = value;
  }

  void addToSubCategoryForZayavki(DocumentReference value) {
    subCategoryForZayavki.add(value);
  }

  void removeFromSubCategoryForZayavki(DocumentReference value) {
    subCategoryForZayavki.remove(value);
  }

  void removeAtIndexFromSubCategoryForZayavki(int index) {
    subCategoryForZayavki.removeAt(index);
  }

  void updateSubCategoryForZayavkiAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    subCategoryForZayavki[index] = updateFn(_subCategoryForZayavki[index]);
  }

  void insertAtIndexInSubCategoryForZayavki(
      int index, DocumentReference value) {
    subCategoryForZayavki.insert(index, value);
  }

  List<DocumentReference> _ZakazDocsForIspolnitel = [];
  List<DocumentReference> get ZakazDocsForIspolnitel => _ZakazDocsForIspolnitel;
  set ZakazDocsForIspolnitel(List<DocumentReference> value) {
    _ZakazDocsForIspolnitel = value;
  }

  void addToZakazDocsForIspolnitel(DocumentReference value) {
    ZakazDocsForIspolnitel.add(value);
  }

  void removeFromZakazDocsForIspolnitel(DocumentReference value) {
    ZakazDocsForIspolnitel.remove(value);
  }

  void removeAtIndexFromZakazDocsForIspolnitel(int index) {
    ZakazDocsForIspolnitel.removeAt(index);
  }

  void updateZakazDocsForIspolnitelAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    ZakazDocsForIspolnitel[index] = updateFn(_ZakazDocsForIspolnitel[index]);
  }

  void insertAtIndexInZakazDocsForIspolnitel(
      int index, DocumentReference value) {
    ZakazDocsForIspolnitel.insert(index, value);
  }

  DocumentReference? _chat;
  DocumentReference? get chat => _chat;
  set chat(DocumentReference? value) {
    _chat = value;
  }

  List<DocumentReference> _zayavki = [];
  List<DocumentReference> get zayavki => _zayavki;
  set zayavki(List<DocumentReference> value) {
    _zayavki = value;
  }

  void addToZayavki(DocumentReference value) {
    zayavki.add(value);
  }

  void removeFromZayavki(DocumentReference value) {
    zayavki.remove(value);
  }

  void removeAtIndexFromZayavki(int index) {
    zayavki.removeAt(index);
  }

  void updateZayavkiAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    zayavki[index] = updateFn(_zayavki[index]);
  }

  void insertAtIndexInZayavki(int index, DocumentReference value) {
    zayavki.insert(index, value);
  }

  DocumentReference? _zakaz;
  DocumentReference? get zakaz => _zakaz;
  set zakaz(DocumentReference? value) {
    _zakaz = value;
  }

  List<DocumentReference> _otkliki = [];
  List<DocumentReference> get otkliki => _otkliki;
  set otkliki(List<DocumentReference> value) {
    _otkliki = value;
  }

  void addToOtkliki(DocumentReference value) {
    otkliki.add(value);
  }

  void removeFromOtkliki(DocumentReference value) {
    otkliki.remove(value);
  }

  void removeAtIndexFromOtkliki(int index) {
    otkliki.removeAt(index);
  }

  void updateOtklikiAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    otkliki[index] = updateFn(_otkliki[index]);
  }

  void insertAtIndexInOtkliki(int index, DocumentReference value) {
    otkliki.insert(index, value);
  }

  DocumentReference? _ispolnitelZakaza;
  DocumentReference? get ispolnitelZakaza => _ispolnitelZakaza;
  set ispolnitelZakaza(DocumentReference? value) {
    _ispolnitelZakaza = value;
  }

  bool _isloading = false;
  bool get isloading => _isloading;
  set isloading(bool value) {
    _isloading = value;
  }

  bool _ZakHome = true;
  bool get ZakHome => _ZakHome;
  set ZakHome(bool value) {
    _ZakHome = value;
  }

  bool _ZakZakaz = false;
  bool get ZakZakaz => _ZakZakaz;
  set ZakZakaz(bool value) {
    _ZakZakaz = value;
  }

  bool _ZakKontakt = false;
  bool get ZakKontakt => _ZakKontakt;
  set ZakKontakt(bool value) {
    _ZakKontakt = value;
  }

  bool _ZakChat = false;
  bool get ZakChat => _ZakChat;
  set ZakChat(bool value) {
    _ZakChat = value;
  }

  bool _ZakMore = false;
  bool get ZakMore => _ZakMore;
  set ZakMore(bool value) {
    _ZakMore = value;
  }

  bool _IspolHome = true;
  bool get IspolHome => _IspolHome;
  set IspolHome(bool value) {
    _IspolHome = value;
  }

  bool _IspolZayavki = false;
  bool get IspolZayavki => _IspolZayavki;
  set IspolZayavki(bool value) {
    _IspolZayavki = value;
  }

  bool _IspolProfile = false;
  bool get IspolProfile => _IspolProfile;
  set IspolProfile(bool value) {
    _IspolProfile = value;
  }

  bool _IspolChat = false;
  bool get IspolChat => _IspolChat;
  set IspolChat(bool value) {
    _IspolChat = value;
  }

  bool _IspolMore = false;
  bool get IspolMore => _IspolMore;
  set IspolMore(bool value) {
    _IspolMore = value;
  }

  List<String> _galeryIspol = [];
  List<String> get galeryIspol => _galeryIspol;
  set galeryIspol(List<String> value) {
    _galeryIspol = value;
  }

  void addToGaleryIspol(String value) {
    galeryIspol.add(value);
  }

  void removeFromGaleryIspol(String value) {
    galeryIspol.remove(value);
  }

  void removeAtIndexFromGaleryIspol(int index) {
    galeryIspol.removeAt(index);
  }

  void updateGaleryIspolAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    galeryIspol[index] = updateFn(_galeryIspol[index]);
  }

  void insertAtIndexInGaleryIspol(int index, String value) {
    galeryIspol.insert(index, value);
  }

  bool _paymentSuccess = false;
  bool get paymentSuccess => _paymentSuccess;
  set paymentSuccess(bool value) {
    _paymentSuccess = value;
  }

  bool _paymentFailed = false;
  bool get paymentFailed => _paymentFailed;
  set paymentFailed(bool value) {
    _paymentFailed = value;
  }

  String _PaymentStatus = '';
  String get PaymentStatus => _PaymentStatus;
  set PaymentStatus(String value) {
    _PaymentStatus = value;
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
  }

  double _paymantProgress = 0.0;
  double get paymantProgress => _paymantProgress;
  set paymantProgress(double value) {
    _paymantProgress = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

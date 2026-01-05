import '/components/custom_appbar/custom_appbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'anketa2_widget.dart' show Anketa2Widget;
import 'package:flutter/material.dart';

class Anketa2Model extends FlutterFlowModel<Anketa2Widget> {
  ///  Local state fields for this page.

  List<String> docs = [];
  void addToDocs(String item) => docs.add(item);
  void removeFromDocs(String item) => docs.remove(item);
  void removeAtIndexFromDocs(int index) => docs.removeAt(index);
  void insertAtIndexInDocs(int index, String item) => docs.insert(index, item);
  void updateDocsAtIndex(int index, Function(String) updateFn) =>
      docs[index] = updateFn(docs[index]);

  List<String> galery = [];
  void addToGalery(String item) => galery.add(item);
  void removeFromGalery(String item) => galery.remove(item);
  void removeAtIndexFromGalery(int index) => galery.removeAt(index);
  void insertAtIndexInGalery(int index, String item) =>
      galery.insert(index, item);
  void updateGaleryAtIndex(int index, Function(String) updateFn) =>
      galery[index] = updateFn(galery[index]);

  bool ispolAvatarLoad = false;

  bool ispolGaleryLoad = false;

  String? payment;

  String? education;

  String? expirience;

  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // Model for customAppbar component.
  late CustomAppbarModel customAppbarModel1;
  bool isDataUploading_ispolnitelAvatar = false;
  FFUploadedFile uploadedLocalFile_ispolnitelAvatar =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_ispolnitelAvatar = '';

  // State field(s) for familiya_ilspol widget.
  FocusNode? familiyaIlspolFocusNode;
  TextEditingController? familiyaIlspolTextController;
  String? Function(BuildContext, String?)?
      familiyaIlspolTextControllerValidator;
  String? _familiyaIlspolTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Фамилия';
    }

    return null;
  }

  // State field(s) for imya_ilspol widget.
  FocusNode? imyaIlspolFocusNode;
  TextEditingController? imyaIlspolTextController;
  String? Function(BuildContext, String?)? imyaIlspolTextControllerValidator;
  String? _imyaIlspolTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Имя';
    }

    return null;
  }

  // State field(s) for vid_ilspol widget.
  FocusNode? vidIlspolFocusNode;
  TextEditingController? vidIlspolTextController;
  String? Function(BuildContext, String?)? vidIlspolTextControllerValidator;
  String? _vidIlspolTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Вид занятости';
    }

    return null;
  }

  // State field(s) for Description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  String? _descriptionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Описание is required';
    }

    return null;
  }

  // State field(s) for address widget.
  String? addressValue;
  FormFieldController<String>? addressValueController;
  // State field(s) for payments_ilspol widget.
  String? paymentsIlspolValue;
  FormFieldController<String>? paymentsIlspolValueController;
  // State field(s) for obrazovanie_ilspol widget.
  String? obrazovanieIlspolValue;
  FormFieldController<String>? obrazovanieIlspolValueController;
  // State field(s) for opit_ilspol widget.
  String? opitIlspolValue;
  FormFieldController<String>? opitIlspolValueController;
  bool isDataUploading_galeryIspolnitel = false;
  FFUploadedFile uploadedLocalFile_galeryIspolnitel =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_galeryIspolnitel = '';

  bool isDataUploading_ispolnitelDoc = false;
  FFUploadedFile uploadedLocalFile_ispolnitelDoc =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_ispolnitelDoc = '';

  // Stores action output result for [Validate Form] action in Button widget.
  bool? valid;
  // Model for customAppbar component.
  late CustomAppbarModel customAppbarModel2;
  bool isDataUploading_zakazchikAvatar = false;
  FFUploadedFile uploadedLocalFile_zakazchikAvatar =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_zakazchikAvatar = '';

  // State field(s) for imya_zakazchik widget.
  FocusNode? imyaZakazchikFocusNode;
  TextEditingController? imyaZakazchikTextController;
  String? Function(BuildContext, String?)? imyaZakazchikTextControllerValidator;
  String? _imyaZakazchikTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Имя';
    }

    return null;
  }

  // State field(s) for Container_zakazchik widget.
  FocusNode? containerZakazchikFocusNode1;
  TextEditingController? containerZakazchikTextController1;
  String? Function(BuildContext, String?)?
      containerZakazchikTextController1Validator;
  String? _containerZakazchikTextController1Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Адрес';
    }

    return null;
  }

  // State field(s) for DropDown_zakazchik widget.
  String? dropDownZakazchikValue;
  FormFieldController<String>? dropDownZakazchikValueController;
  // State field(s) for Container_zakazchik widget.
  FocusNode? containerZakazchikFocusNode2;
  TextEditingController? containerZakazchikTextController2;
  String? Function(BuildContext, String?)?
      containerZakazchikTextController2Validator;
  // State field(s) for Container_zakazchik widget.
  FocusNode? containerZakazchikFocusNode3;
  TextEditingController? containerZakazchikTextController3;
  String? Function(BuildContext, String?)?
      containerZakazchikTextController3Validator;

  @override
  void initState(BuildContext context) {
    customAppbarModel1 = createModel(context, () => CustomAppbarModel());
    familiyaIlspolTextControllerValidator =
        _familiyaIlspolTextControllerValidator;
    imyaIlspolTextControllerValidator = _imyaIlspolTextControllerValidator;
    vidIlspolTextControllerValidator = _vidIlspolTextControllerValidator;
    descriptionTextControllerValidator = _descriptionTextControllerValidator;
    customAppbarModel2 = createModel(context, () => CustomAppbarModel());
    imyaZakazchikTextControllerValidator =
        _imyaZakazchikTextControllerValidator;
    containerZakazchikTextController1Validator =
        _containerZakazchikTextController1Validator;
  }

  @override
  void dispose() {
    customAppbarModel1.dispose();
    familiyaIlspolFocusNode?.dispose();
    familiyaIlspolTextController?.dispose();

    imyaIlspolFocusNode?.dispose();
    imyaIlspolTextController?.dispose();

    vidIlspolFocusNode?.dispose();
    vidIlspolTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    customAppbarModel2.dispose();
    imyaZakazchikFocusNode?.dispose();
    imyaZakazchikTextController?.dispose();

    containerZakazchikFocusNode1?.dispose();
    containerZakazchikTextController1?.dispose();

    containerZakazchikFocusNode2?.dispose();
    containerZakazchikTextController2?.dispose();

    containerZakazchikFocusNode3?.dispose();
    containerZakazchikTextController3?.dispose();
  }
}

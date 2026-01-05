import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/zakazchik/navigation/nav_zak/nav_zak_widget.dart';
import '/index.dart';
import 'update_zakaz_widget.dart' show UpdateZakazWidget;
import 'package:flutter/material.dart';

class UpdateZakazModel extends FlutterFlowModel<UpdateZakazWidget> {
  ///  Local state fields for this page.

  List<String> images = [];
  void addToImages(String item) => images.add(item);
  void removeFromImages(String item) => images.remove(item);
  void removeAtIndexFromImages(int index) => images.removeAt(index);
  void insertAtIndexInImages(int index, String item) =>
      images.insert(index, item);
  void updateImagesAtIndex(int index, Function(String) updateFn) =>
      images[index] = updateFn(images[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  String? _nameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'name is required';
    }

    return null;
  }

  // State field(s) for DescriptionWork widget.
  FocusNode? descriptionWorkFocusNode;
  TextEditingController? descriptionWorkTextController;
  String? Function(BuildContext, String?)?
      descriptionWorkTextControllerValidator;
  String? _descriptionWorkTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'description is required';
    }

    return null;
  }

  // State field(s) for addres widget.
  FocusNode? addresFocusNode;
  TextEditingController? addresTextController;
  String? Function(BuildContext, String?)? addresTextControllerValidator;
  String? _addresTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'city is required';
    }

    return null;
  }

  // State field(s) for Price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  String? _priceTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'price is required';
    }

    return null;
  }

  // State field(s) for StartOfWork widget.
  String? startOfWorkValue;
  FormFieldController<String>? startOfWorkValueController;
  // State field(s) for StageOfWork widget.
  String? stageOfWorkValue;
  FormFieldController<String>? stageOfWorkValueController;
  // State field(s) for imya_zakazchik widget.
  FocusNode? imyaZakazchikFocusNode;
  TextEditingController? imyaZakazchikTextController;
  String? Function(BuildContext, String?)? imyaZakazchikTextControllerValidator;
  String? _imyaZakazchikTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'name_contact is required';
    }

    return null;
  }

  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;
  // State field(s) for phone widget.
  FocusNode? phoneFocusNode;
  TextEditingController? phoneTextController;
  String? Function(BuildContext, String?)? phoneTextControllerValidator;
  String? _phoneTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'phone_contact is required';
    }

    return null;
  }

  bool isDataUploading_updateImgsIspolnitel = false;
  FFUploadedFile uploadedLocalFile_updateImgsIspolnitel =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_updateImgsIspolnitel = '';

  // Stores action output result for [Validate Form] action in Button widget.
  bool? valid;
  // Model for nav_Zak component.
  late NavZakModel navZakModel;

  @override
  void initState(BuildContext context) {
    nameTextControllerValidator = _nameTextControllerValidator;
    descriptionWorkTextControllerValidator =
        _descriptionWorkTextControllerValidator;
    addresTextControllerValidator = _addresTextControllerValidator;
    priceTextControllerValidator = _priceTextControllerValidator;
    imyaZakazchikTextControllerValidator =
        _imyaZakazchikTextControllerValidator;
    phoneTextControllerValidator = _phoneTextControllerValidator;
    navZakModel = createModel(context, () => NavZakModel());
  }

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    descriptionWorkFocusNode?.dispose();
    descriptionWorkTextController?.dispose();

    addresFocusNode?.dispose();
    addresTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    imyaZakazchikFocusNode?.dispose();
    imyaZakazchikTextController?.dispose();

    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();

    phoneFocusNode?.dispose();
    phoneTextController?.dispose();

    navZakModel.dispose();
  }
}

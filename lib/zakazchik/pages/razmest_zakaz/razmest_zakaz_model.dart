import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'razmest_zakaz_widget.dart' show RazmestZakazWidget;
import 'package:flutter/material.dart';

class RazmestZakazModel extends FlutterFlowModel<RazmestZakazWidget> {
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
      return 'основная задача is required';
    }

    return null;
  }

  // State field(s) for StartOfWork widget.
  String? startOfWorkValue;
  FormFieldController<String>? startOfWorkValueController;
  // State field(s) for StageOfWork widget.
  String? stageOfWorkValue;
  FormFieldController<String>? stageOfWorkValueController;
  // State field(s) for DescriptionWork widget.
  FocusNode? descriptionWorkFocusNode;
  TextEditingController? descriptionWorkTextController;
  String? Function(BuildContext, String?)?
      descriptionWorkTextControllerValidator;
  String? _descriptionWorkTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ваше описание задачи или проблемы .. is required';
    }

    return null;
  }

  bool isDataUploading_imgsIspolnitel = false;
  FFUploadedFile uploadedLocalFile_imgsIspolnitel =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_imgsIspolnitel = '';

  // State field(s) for Price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  String? _priceTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ваше предложение по цене is required';
    }

    return null;
  }

  // State field(s) for addres widget.
  FocusNode? addresFocusNode;
  TextEditingController? addresTextController;
  String? Function(BuildContext, String?)? addresTextControllerValidator;
  String? _addresTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Добавьте адрес';
    }

    return null;
  }

  // State field(s) for imya_zakazchik widget.
  FocusNode? imyaZakazchikFocusNode;
  TextEditingController? imyaZakazchikTextController;
  String? Function(BuildContext, String?)? imyaZakazchikTextControllerValidator;
  String? _imyaZakazchikTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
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
      return 'Номер телефона is required';
    }

    return null;
  }

  // Stores action output result for [Validate Form] action in Button widget.
  bool? valid;

  @override
  void initState(BuildContext context) {
    nameTextControllerValidator = _nameTextControllerValidator;
    descriptionWorkTextControllerValidator =
        _descriptionWorkTextControllerValidator;
    priceTextControllerValidator = _priceTextControllerValidator;
    addresTextControllerValidator = _addresTextControllerValidator;
    imyaZakazchikTextControllerValidator =
        _imyaZakazchikTextControllerValidator;
    phoneTextControllerValidator = _phoneTextControllerValidator;
  }

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    descriptionWorkFocusNode?.dispose();
    descriptionWorkTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    addresFocusNode?.dispose();
    addresTextController?.dispose();

    imyaZakazchikFocusNode?.dispose();
    imyaZakazchikTextController?.dispose();

    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();

    phoneFocusNode?.dispose();
    phoneTextController?.dispose();
  }
}

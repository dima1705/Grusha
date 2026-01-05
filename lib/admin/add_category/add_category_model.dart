import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'add_category_widget.dart' show AddCategoryWidget;
import 'package:flutter/material.dart';

class AddCategoryModel extends FlutterFlowModel<AddCategoryWidget> {
  ///  Local state fields for this component.

  String? image;

  List<String> subCategory = [];
  void addToSubCategory(String item) => subCategory.add(item);
  void removeFromSubCategory(String item) => subCategory.remove(item);
  void removeAtIndexFromSubCategory(int index) => subCategory.removeAt(index);
  void insertAtIndexInSubCategory(int index, String item) =>
      subCategory.insert(index, item);
  void updateSubCategoryAtIndex(int index, Function(String) updateFn) =>
      subCategory[index] = updateFn(subCategory[index]);

  ///  State fields for stateful widgets in this component.

  bool isDataUploading_addImgCategory = false;
  FFUploadedFile uploadedLocalFile_addImgCategory =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_addImgCategory = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  CategoryRecord? categoryDoc;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import 'edit_category_widget.dart' show EditCategoryWidget;
import 'package:flutter/material.dart';

class EditCategoryModel extends FlutterFlowModel<EditCategoryWidget> {
  ///  Local state fields for this component.

  String? image;

  ///  State fields for stateful widgets in this component.

  bool isDataUploading_imgCategory = false;
  FFUploadedFile uploadedLocalFile_imgCategory =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_imgCategory = '';

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;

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

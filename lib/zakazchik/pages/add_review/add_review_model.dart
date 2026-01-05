import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_review_widget.dart' show AddReviewWidget;
import 'package:flutter/material.dart';

class AddReviewModel extends FlutterFlowModel<AddReviewWidget> {
  ///  Local state fields for this page.

  List<String> galery = [];
  void addToGalery(String item) => galery.add(item);
  void removeFromGalery(String item) => galery.remove(item);
  void removeAtIndexFromGalery(int index) => galery.removeAt(index);
  void insertAtIndexInGalery(int index, String item) =>
      galery.insert(index, item);
  void updateGaleryAtIndex(int index, Function(String) updateFn) =>
      galery[index] = updateFn(galery[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for title widget.
  FocusNode? titleFocusNode;
  TextEditingController? titleTextController;
  String? Function(BuildContext, String?)? titleTextControllerValidator;
  // State field(s) for RatingBar widget.
  double? ratingBarValue;
  // State field(s) for DescriptionWork widget.
  FocusNode? descriptionWorkFocusNode;
  TextEditingController? descriptionWorkTextController;
  String? Function(BuildContext, String?)?
      descriptionWorkTextControllerValidator;
  bool isDataUploading_galeryIspolnitelReview = false;
  FFUploadedFile uploadedLocalFile_galeryIspolnitelReview =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_galeryIspolnitelReview = '';

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ReviewsRecord? review;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    titleFocusNode?.dispose();
    titleTextController?.dispose();

    descriptionWorkFocusNode?.dispose();
    descriptionWorkTextController?.dispose();
  }
}

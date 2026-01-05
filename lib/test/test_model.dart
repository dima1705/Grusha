import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/post_job/post_job_widget.dart';
import 'test_widget.dart' show TestWidget;
import 'package:flutter/material.dart';

class TestModel extends FlutterFlowModel<TestWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for RatingBar widget.
  double? ratingBarValue1;
  // Model for postJob component.
  late PostJobModel postJobModel;

  @override
  void initState(BuildContext context) {
    postJobModel = createModel(context, () => PostJobModel());
  }

  @override
  void dispose() {
    postJobModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/post_job/post_job_widget.dart';
import 'prof_widget.dart' show ProfWidget;
import 'package:flutter/material.dart';

class ProfModel extends FlutterFlowModel<ProfWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for RatingBar widget.
  double? ratingBarValue1;
  // Model for postJob component.
  late PostJobModel postJobModel;
  // State field(s) for RatingBar widget.
  double? ratingBarValue2;
  // State field(s) for RatingBar widget.
  double? ratingBarValue3;

  @override
  void initState(BuildContext context) {
    postJobModel = createModel(context, () => PostJobModel());
  }

  @override
  void dispose() {
    postJobModel.dispose();
  }
}

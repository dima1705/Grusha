import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/navigation/nav_zak/nav_zak_widget.dart';
import '/index.dart';
import 'ispolnitely_spec_widget.dart' show IspolnitelySpecWidget;
import 'package:flutter/material.dart';

class IspolnitelySpecModel extends FlutterFlowModel<IspolnitelySpecWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for nav_Zak component.
  late NavZakModel navZakModel;

  @override
  void initState(BuildContext context) {
    navZakModel = createModel(context, () => NavZakModel());
  }

  @override
  void dispose() {
    navZakModel.dispose();
  }
}

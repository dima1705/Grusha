import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/navigation/nav_zak/nav_zak_widget.dart';
import '/index.dart';
import 'moi_zakazy_widget.dart' show MoiZakazyWidget;
import 'package:flutter/material.dart';

class MoiZakazyModel extends FlutterFlowModel<MoiZakazyWidget> {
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

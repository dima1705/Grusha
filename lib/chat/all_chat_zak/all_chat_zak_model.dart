import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/navigation/nav_ispoln/nav_ispoln_widget.dart';
import '/zakazchik/navigation/nav_zak/nav_zak_widget.dart';
import '/index.dart';
import 'all_chat_zak_widget.dart' show AllChatZakWidget;
import 'package:flutter/material.dart';

class AllChatZakModel extends FlutterFlowModel<AllChatZakWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for nav_Zak component.
  late NavZakModel navZakModel;
  // Model for nav_Ispoln component.
  late NavIspolnModel navIspolnModel;

  @override
  void initState(BuildContext context) {
    navZakModel = createModel(context, () => NavZakModel());
    navIspolnModel = createModel(context, () => NavIspolnModel());
  }

  @override
  void dispose() {
    navZakModel.dispose();
    navIspolnModel.dispose();
  }
}

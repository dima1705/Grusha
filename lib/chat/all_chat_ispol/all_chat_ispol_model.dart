import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/navigation/nav_ispoln/nav_ispoln_widget.dart';
import '/index.dart';
import 'all_chat_ispol_widget.dart' show AllChatIspolWidget;
import 'package:flutter/material.dart';

class AllChatIspolModel extends FlutterFlowModel<AllChatIspolWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for nav_Ispoln component.
  late NavIspolnModel navIspolnModel;

  @override
  void initState(BuildContext context) {
    navIspolnModel = createModel(context, () => NavIspolnModel());
  }

  @override
  void dispose() {
    navIspolnModel.dispose();
  }
}

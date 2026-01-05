import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/navigation/nav_zak/nav_zak_widget.dart';
import '/index.dart';
import 'zakaz_widget.dart' show ZakazWidget;
import 'package:flutter/material.dart';

class ZakazModel extends FlutterFlowModel<ZakazWidget> {
  ///  Local state fields for this page.

  UsersRecord? currentIspolnitel;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ChatsRecord? chatZakaz;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatsRecord? chat;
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

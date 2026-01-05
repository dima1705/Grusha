import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'kontact_widget.dart' show KontactWidget;
import 'package:flutter/material.dart';

class KontactModel extends FlutterFlowModel<KontactWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in Kontact widget.
  ChatsRecord? chat;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatsRecord? chatDoc;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChatsRecord? chatDocCopy;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

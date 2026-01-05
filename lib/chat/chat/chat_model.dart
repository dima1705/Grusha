import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'chat_widget.dart' show ChatWidget;
import 'package:flutter/material.dart';

class ChatModel extends FlutterFlowModel<ChatWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> lastMessageSeenBY = [];
  void addToLastMessageSeenBY(DocumentReference item) =>
      lastMessageSeenBY.add(item);
  void removeFromLastMessageSeenBY(DocumentReference item) =>
      lastMessageSeenBY.remove(item);
  void removeAtIndexFromLastMessageSeenBY(int index) =>
      lastMessageSeenBY.removeAt(index);
  void insertAtIndexInLastMessageSeenBY(int index, DocumentReference item) =>
      lastMessageSeenBY.insert(index, item);
  void updateLastMessageSeenBYAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      lastMessageSeenBY[index] = updateFn(lastMessageSeenBY[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nickname widget.
  FocusNode? nicknameFocusNode;
  TextEditingController? nicknameTextController;
  String? Function(BuildContext, String?)? nicknameTextControllerValidator;
  String? _nicknameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Пустое сообщение';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatMessagesRecord? messages;

  @override
  void initState(BuildContext context) {
    nicknameTextControllerValidator = _nicknameTextControllerValidator;
  }

  @override
  void dispose() {
    nicknameFocusNode?.dispose();
    nicknameTextController?.dispose();
  }
}

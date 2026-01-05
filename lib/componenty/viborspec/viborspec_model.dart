import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import 'viborspec_widget.dart' show ViborspecWidget;
import 'package:flutter/material.dart';

class ViborspecModel extends FlutterFlowModel<ViborspecWidget> {
  ///  Local state fields for this component.

  List<DocumentReference> userChat = [];
  void addToUserChat(DocumentReference item) => userChat.add(item);
  void removeFromUserChat(DocumentReference item) => userChat.remove(item);
  void removeAtIndexFromUserChat(int index) => userChat.removeAt(index);
  void insertAtIndexInUserChat(int index, DocumentReference item) =>
      userChat.insert(index, item);
  void updateUserChatAtIndex(int index, Function(DocumentReference) updateFn) =>
      userChat[index] = updateFn(userChat[index]);

  ///  State fields for stateful widgets in this component.

  Completer<ZakazRecord>? documentRequestCompleter;
  // Stores action output result for [Backend Call - Create Document] action in Icon widget.
  ChatsRecord? chat;
  // Stores action output result for [Backend Call - Create Document] action in Icon widget.
  ChatMessagesRecord? deatailszakaz;
  // Stores action output result for [Backend Call - Create Document] action in Icon widget.
  ChatMessagesRecord? deatailsispolnitel;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  Future waitForDocumentRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = documentRequestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}

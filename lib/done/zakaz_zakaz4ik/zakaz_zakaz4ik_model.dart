import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'zakaz_zakaz4ik_widget.dart' show ZakazZakaz4ikWidget;
import 'package:flutter/material.dart';

class ZakazZakaz4ikModel extends FlutterFlowModel<ZakazZakaz4ikWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> usersChat = [];
  void addToUsersChat(DocumentReference item) => usersChat.add(item);
  void removeFromUsersChat(DocumentReference item) => usersChat.remove(item);
  void removeAtIndexFromUsersChat(int index) => usersChat.removeAt(index);
  void insertAtIndexInUsersChat(int index, DocumentReference item) =>
      usersChat.insert(index, item);
  void updateUsersChatAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      usersChat[index] = updateFn(usersChat[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

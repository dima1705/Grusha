import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/navigation/nav_ispoln/nav_ispoln_widget.dart';
import '/index.dart';
import 'home_ispol_widget.dart' show HomeIspolWidget;
import 'package:flutter/material.dart';

class HomeIspolModel extends FlutterFlowModel<HomeIspolWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> categorys = [];
  void addToCategorys(DocumentReference item) => categorys.add(item);
  void removeFromCategorys(DocumentReference item) => categorys.remove(item);
  void removeAtIndexFromCategorys(int index) => categorys.removeAt(index);
  void insertAtIndexInCategorys(int index, DocumentReference item) =>
      categorys.insert(index, item);
  void updateCategorysAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      categorys[index] = updateFn(categorys[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Home_Ispol widget.
  List<ZakazRecord>? zakazDocs;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ZakazRecord>? filtered;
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

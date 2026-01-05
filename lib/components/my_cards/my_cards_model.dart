import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/is_loading/is_loading_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'my_cards_widget.dart' show MyCardsWidget;
import 'package:flutter/material.dart';

class MyCardsModel extends FlutterFlowModel<MyCardsWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Charge Payment)] action in Container widget.
  ApiCallResponse? paymentUser;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  PaymentsRecord? paymentReceipt;
  // Model for isLoading component.
  late IsLoadingModel isLoadingModel;

  @override
  void initState(BuildContext context) {
    isLoadingModel = createModel(context, () => IsLoadingModel());
  }

  @override
  void dispose() {
    isLoadingModel.dispose();
  }
}

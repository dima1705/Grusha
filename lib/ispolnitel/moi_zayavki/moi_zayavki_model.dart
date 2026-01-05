import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/empty_list/empty_list_widget.dart';
import '/components/is_loading/is_loading_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/navigation/nav_ispoln/nav_ispoln_widget.dart';
import '/index.dart';
import 'moi_zayavki_widget.dart' show MoiZayavkiWidget;
import 'package:flutter/material.dart';

class MoiZayavkiModel extends FlutterFlowModel<MoiZayavkiWidget> {
  ///  Local state fields for this page.

  bool inSearch = true;

  bool atWork = false;

  bool isClosed = false;

  bool isRefund = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in MoiZayavki widget.
  List<ZakazRecord>? zayavki;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ZakazRecord>? zayavkiinSearch;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ZakazRecord>? zayavkiAtWork;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ZakazRecord>? zayavkiClosed;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ZakazRecord>? zayavkiRefund;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  PaymentsRecord? paymentUser1;
  // Stores action output result for [Backend Call - API (REFUND)] action in Button widget.
  ApiCallResponse? apiResultRefund;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  PaymentsRecord? payment;
  // Model for emptyList component.
  late EmptyListModel emptyListModel;
  // Model for nav_Ispoln component.
  late NavIspolnModel navIspolnModel;
  // Model for isLoading component.
  late IsLoadingModel isLoadingModel;

  @override
  void initState(BuildContext context) {
    emptyListModel = createModel(context, () => EmptyListModel());
    navIspolnModel = createModel(context, () => NavIspolnModel());
    isLoadingModel = createModel(context, () => IsLoadingModel());
  }

  @override
  void dispose() {
    emptyListModel.dispose();
    navIspolnModel.dispose();
    isLoadingModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import 'price_cat_widget.dart' show PriceCatWidget;
import 'package:flutter/material.dart';

class PriceCatModel extends FlutterFlowModel<PriceCatWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    priceFocusNode?.dispose();
    priceTextController?.dispose();
  }
}

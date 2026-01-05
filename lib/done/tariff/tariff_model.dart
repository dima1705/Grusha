import '/flutter_flow/flutter_flow_util.dart';
import 'tariff_widget.dart' show TariffWidget;
import 'package:flutter/material.dart';

class TariffModel extends FlutterFlowModel<TariffWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

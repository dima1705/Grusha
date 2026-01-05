import '/done/footerwebpay/footerwebpay_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/zakazchik/navigation/nav_zak/nav_zak_widget.dart';
import '/index.dart';
import 'home_zak_widget.dart' show HomeZakWidget;
import 'package:flutter/material.dart';

class HomeZakModel extends FlutterFlowModel<HomeZakWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for footerwebpay component.
  late FooterwebpayModel footerwebpayModel;
  // Model for nav_Zak component.
  late NavZakModel navZakModel;

  @override
  void initState(BuildContext context) {
    footerwebpayModel = createModel(context, () => FooterwebpayModel());
    navZakModel = createModel(context, () => NavZakModel());
  }

  @override
  void dispose() {
    footerwebpayModel.dispose();
    navZakModel.dispose();
  }
}

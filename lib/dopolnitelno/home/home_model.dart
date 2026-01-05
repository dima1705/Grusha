import '/done/footerwebpay/footerwebpay_widget.dart';
import '/done/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for footerwebpay component.
  late FooterwebpayModel footerwebpayModel1;
  // Model for footerwebpay component.
  late FooterwebpayModel footerwebpayModel2;
  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    footerwebpayModel1 = createModel(context, () => FooterwebpayModel());
    footerwebpayModel2 = createModel(context, () => FooterwebpayModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    footerwebpayModel1.dispose();
    footerwebpayModel2.dispose();
    navBarModel.dispose();
  }
}

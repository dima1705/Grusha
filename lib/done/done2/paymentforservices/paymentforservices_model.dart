import '/done/footerwebpay/footerwebpay_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'paymentforservices_widget.dart' show PaymentforservicesWidget;
import 'package:flutter/material.dart';

class PaymentforservicesModel
    extends FlutterFlowModel<PaymentforservicesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for footerwebpay component.
  late FooterwebpayModel footerwebpayModel;

  @override
  void initState(BuildContext context) {
    footerwebpayModel = createModel(context, () => FooterwebpayModel());
  }

  @override
  void dispose() {
    footerwebpayModel.dispose();
  }
}

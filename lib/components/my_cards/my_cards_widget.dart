import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/is_loading/is_loading_widget.dart';
import '/components/success_pay/success_pay_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'my_cards_model.dart';
export 'my_cards_model.dart';

class MyCardsWidget extends StatefulWidget {
  const MyCardsWidget({
    super.key,
    this.cards,
    this.amount,
    this.description,
    this.zakaz,
  });

  final List<DocumentReference>? cards;
  final int? amount;
  final String? description;
  final DocumentReference? zakaz;

  @override
  State<MyCardsWidget> createState() => _MyCardsWidgetState();
}

class _MyCardsWidgetState extends State<MyCardsWidget> {
  late MyCardsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyCardsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Stack(
      alignment: AlignmentDirectional(0.0, 1.0),
      children: [
        Material(
          color: Colors.transparent,
          elevation: 10.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(0.0),
              bottomRight: Radius.circular(0.0),
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
          ),
          child: Container(
            width: double.infinity,
            height: 130.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(0.0),
                bottomRight: Radius.circular(0.0),
                topLeft: Radius.circular(30.0),
                topRight: Radius.circular(30.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(10.0, 30.0, 10.0, 0.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Builder(
                      builder: (context) {
                        final card =
                            widget.cards?.map((e) => e).toList().toList() ??
                                [];

                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(card.length, (cardIndex) {
                            final cardItem = card[cardIndex];
                            return Builder(
                              builder: (context) =>
                                  StreamBuilder<UserCardsRecord>(
                                stream: UserCardsRecord.getDocument(cardItem),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 50.0,
                                        height: 50.0,
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                          ),
                                        ),
                                      ),
                                    );
                                  }

                                  final containerUserCardsRecord =
                                      snapshot.data!;

                                  return InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'MY_CARDS_COMP_Container_ovxhck9k_ON_TAP');
                                      logFirebaseEvent(
                                          'Container_update_app_state');
                                      FFAppState().PaymentStatus =
                                          'Списание средств';
                                      FFAppState().paymantProgress = 0.5;
                                      FFAppState().isLoading = true;
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Container_backend_call');
                                      _model.paymentUser =
                                          await ChargePaymentCall.call(
                                        creditCardToken:
                                            containerUserCardsRecord.cardToken,
                                        amount: widget.amount?.toString(),
                                        description: widget.description,
                                        customerEmail: currentUserEmail,
                                      );

                                      if (ChargePaymentCall.isSuccess(
                                            (_model.paymentUser?.jsonBody ??
                                                ''),
                                          ) ==
                                          true) {
                                        logFirebaseEvent(
                                            'Container_update_app_state');
                                        FFAppState().PaymentStatus =
                                            'Проверка статуса оплаты';
                                        FFAppState().paymantProgress = 0.95;
                                        safeSetState(() {});
                                        logFirebaseEvent(
                                            'Container_backend_call');

                                        var paymentsRecordReference =
                                            PaymentsRecord.collection.doc();
                                        await paymentsRecordReference.set({
                                          ...createPaymentsRecordData(
                                            paymentAmount:
                                                (widget.amount!) / 100,
                                            paymentDescription:
                                                widget.description,
                                            paymentUser: currentUserReference,
                                            paymentTransactionID:
                                                ChargePaymentCall.transactionID(
                                              (_model.paymentUser?.jsonBody ??
                                                  ''),
                                            ),
                                            paymentStatus:
                                                ChargePaymentCall.paymentStatus(
                                              (_model.paymentUser?.jsonBody ??
                                                  ''),
                                            ),
                                            paymentReceiptUrl: ChargePaymentCall
                                                .paymentReceipt(
                                              (_model.paymentUser?.jsonBody ??
                                                  ''),
                                            ),
                                            paymentZakaz: widget.zakaz,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'payment_created_at':
                                                  FieldValue.serverTimestamp(),
                                            },
                                          ),
                                        });
                                        _model.paymentReceipt =
                                            PaymentsRecord.getDocumentFromData({
                                          ...createPaymentsRecordData(
                                            paymentAmount:
                                                (widget.amount!) / 100,
                                            paymentDescription:
                                                widget.description,
                                            paymentUser: currentUserReference,
                                            paymentTransactionID:
                                                ChargePaymentCall.transactionID(
                                              (_model.paymentUser?.jsonBody ??
                                                  ''),
                                            ),
                                            paymentStatus:
                                                ChargePaymentCall.paymentStatus(
                                              (_model.paymentUser?.jsonBody ??
                                                  ''),
                                            ),
                                            paymentReceiptUrl: ChargePaymentCall
                                                .paymentReceipt(
                                              (_model.paymentUser?.jsonBody ??
                                                  ''),
                                            ),
                                            paymentZakaz: widget.zakaz,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'payment_created_at':
                                                  DateTime.now(),
                                            },
                                          ),
                                        }, paymentsRecordReference);
                                        logFirebaseEvent(
                                            'Container_backend_call');

                                        await currentUserReference!.update({
                                          ...mapToFirestore(
                                            {
                                              'user_payments':
                                                  FieldValue.arrayUnion([
                                                _model.paymentReceipt?.reference
                                              ]),
                                            },
                                          ),
                                        });
                                        logFirebaseEvent(
                                            'Container_update_app_state');
                                        FFAppState().PaymentStatus = '';
                                        FFAppState().isLoading = false;
                                        FFAppState().zakaz = widget.zakaz;
                                        FFAppState().paymantProgress = 0.0;
                                        safeSetState(() {});
                                        logFirebaseEvent(
                                            'Container_alert_dialog');
                                        await showDialog(
                                          context: context,
                                          builder: (dialogContext) {
                                            return Dialog(
                                              elevation: 0,
                                              insetPadding: EdgeInsets.zero,
                                              backgroundColor:
                                                  Colors.transparent,
                                              alignment:
                                                  AlignmentDirectional(0.0, 0.0)
                                                      .resolve(
                                                          Directionality.of(
                                                              context)),
                                              child: SuccessPayWidget(),
                                            );
                                          },
                                        );

                                        logFirebaseEvent(
                                            'Container_wait__delay');
                                        await Future.delayed(
                                          Duration(
                                            milliseconds: 500,
                                          ),
                                        );
                                        logFirebaseEvent(
                                            'Container_backend_call');

                                        await widget.zakaz!.update({
                                          ...mapToFirestore(
                                            {
                                              'otklik': FieldValue.arrayUnion(
                                                  [currentUserReference]),
                                              'payments_for_responces':
                                                  FieldValue.arrayUnion([
                                                _model.paymentReceipt?.reference
                                              ]),
                                            },
                                          ),
                                        });
                                        logFirebaseEvent(
                                            'Container_navigate_to');

                                        context.pushNamed(
                                            MoiZayavkiWidget.routeName);
                                      } else {
                                        logFirebaseEvent(
                                            'Container_alert_dialog');
                                        await showDialog(
                                          context: context,
                                          builder: (alertDialogContext) {
                                            return AlertDialog(
                                              title: Text('Ошибка'),
                                              content: Text(
                                                  'Произошла ошибка оплаты. Повторите попытку'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext),
                                                  child: Text('Ok'),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                        logFirebaseEvent(
                                            'Container_update_app_state');
                                        FFAppState().PaymentStatus = '';
                                        FFAppState().isLoading = false;
                                        FFAppState().paymantProgress = 0.0;
                                        safeSetState(() {});
                                      }

                                      safeSetState(() {});
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            width: 50.0,
                                            height: 30.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              borderRadius:
                                                  BorderRadius.circular(4.0),
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Text(
                                                valueOrDefault<String>(
                                                  containerUserCardsRecord
                                                      .cardBrand,
                                                  'visa',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.rubik(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      10.0, 0.0, 10.0, 0.0),
                                              child: Container(
                                                width: 100.0,
                                                height: 50.0,
                                                decoration: BoxDecoration(),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      valueOrDefault<String>(
                                                        containerUserCardsRecord
                                                            .cardHolder,
                                                        'DZMITRY SCHARBAKOU',
                                                      ),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .rubik(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    Text(
                                                      (String var1) {
                                                        return var1.substring(
                                                                0, 4) +
                                                            '**** ****' +
                                                            var1.substring(
                                                                var1.length -
                                                                    4);
                                                      }(containerUserCardsRecord
                                                          .cardNumber),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .rubik(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: 60.0,
                                            height: 30.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Text(
                                                '${containerUserCardsRecord.cardExpMonth}/${containerUserCardsRecord.cardExpYear}',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.rubik(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          }),
                        );
                      },
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          logFirebaseEvent(
                              'MY_CARDS_COMP_Container_g9w16tew_ON_TAP');
                          logFirebaseEvent('Container_navigate_to');

                          context.pushNamed(
                            PaymentPageWidget.routeName,
                            queryParameters: {
                              'amount': serializeParam(
                                widget.amount,
                                ParamType.int,
                              ),
                              'description': serializeParam(
                                widget.description,
                                ParamType.String,
                              ),
                              'zakaz': serializeParam(
                                widget.zakaz,
                                ParamType.DocumentReference,
                              ),
                            }.withoutNulls,
                          );
                        },
                        child: Container(
                          width: 50.0,
                          height: 30.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            borderRadius: BorderRadius.circular(4.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).tertiary,
                              width: 2.0,
                            ),
                          ),
                          child: Icon(
                            Icons.add_rounded,
                            color: FlutterFlowTheme.of(context).tertiary,
                            size: 24.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (FFAppState().isLoading)
          wrapWithModel(
            model: _model.isLoadingModel,
            updateCallback: () => safeSetState(() {}),
            child: IsLoadingWidget(),
          ),
      ],
    );
  }
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'payments_model.dart';
export 'payments_model.dart';

class PaymentsWidget extends StatefulWidget {
  const PaymentsWidget({
    super.key,
    required this.zakaz,
  });

  final DocumentReference? zakaz;

  @override
  State<PaymentsWidget> createState() => _PaymentsWidgetState();
}

class _PaymentsWidgetState extends State<PaymentsWidget> {
  late PaymentsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaymentsModel());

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

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 12.0),
      child: FutureBuilder<ZakazRecord>(
        future: ZakazRecord.getDocumentOnce(widget.zakaz!),
        builder: (context, snapshot) {
          // Customize what your widget looks like when it's loading.
          if (!snapshot.hasData) {
            return Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            );
          }

          final propertyDetailsZakazRecord = snapshot.data!;

          return Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: 470.0,
            ),
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              boxShadow: [
                BoxShadow(
                  blurRadius: 3.0,
                  color: Color(0x33000000),
                  offset: Offset(
                    0.0,
                    1.0,
                  ),
                )
              ],
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 4.0),
                    child: Text(
                      'Вы откликнулись на заказ',
                      style: FlutterFlowTheme.of(context).titleLarge.override(
                            font: GoogleFonts.rubik(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleLarge
                                .fontStyle,
                          ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                    child: Text(
                      'Для дальнейшего получения заказа необходимо произвести оплату ${propertyDetailsZakazRecord.priceOtklik.toString()} руб.',
                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                            font: GoogleFonts.rubik(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontStyle,
                          ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'PAYMENTS_COMP_Container_9hpuwzqs_ON_TAP');
                            logFirebaseEvent('Container_backend_call');

                            await propertyDetailsZakazRecord.reference.update({
                              ...mapToFirestore(
                                {
                                  'otklik': FieldValue.arrayUnion(
                                      [currentUserReference]),
                                },
                              ),
                            });
                            logFirebaseEvent('Container_backend_call');

                            await currentUserReference!.update({
                              ...mapToFirestore(
                                {
                                  'userOtklik': FieldValue.arrayUnion(
                                      [propertyDetailsZakazRecord.reference]),
                                },
                              ),
                            });
                            logFirebaseEvent('Container_backend_call');

                            await PaymentsZakazRecord.collection
                                .doc()
                                .set(createPaymentsZakazRecordData(
                                  user: currentUserReference,
                                  zakaz: propertyDetailsZakazRecord.reference,
                                  category: propertyDetailsZakazRecord.category,
                                  price: propertyDetailsZakazRecord.priceOtklik,
                                  dateCreating: getCurrentTimestamp,
                                  check: true,
                                  publish: false,
                                  close: false,
                                  zakazpayments: false,
                                  otklikpayments: true,
                                ));
                            logFirebaseEvent('Container_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Спасибо! Ожидайте подтверждения оплаты!',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 2000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).secondary,
                              ),
                            );
                            logFirebaseEvent(
                                'Container_trigger_push_notification');
                            triggerPushNotification(
                              notificationTitle: 'Оплата отклика',
                              notificationText:
                                  'Пользователь: ${currentUserDisplayName} оплачивает отклик для заказа',
                              scheduledTime: getCurrentTimestamp,
                              notificationSound: 'default',
                              userRefs: [FFAppState().admin!],
                              initialPageName: 'dashboard',
                              parameterData: {},
                            );
                            logFirebaseEvent('Container_backend_call');
                            _model.categoryPayments =
                                await CategoryRecord.getDocumentOnce(
                                    propertyDetailsZakazRecord.category!);
                            logFirebaseEvent('Container_launch_u_r_l');
                            await launchURL(
                                _model.categoryPayments!.linkPayments);

                            safeSetState(() {});
                          },
                          child: Container(
                            height: 32.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).secondary,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Text(
                                'Оплатить',
                                style: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.rubik(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      color: Colors.white,
                                      fontSize: 14.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

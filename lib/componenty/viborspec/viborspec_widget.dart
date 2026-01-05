import '/backend/backend.dart';
import '/done/isnot/isnot_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'viborspec_model.dart';
export 'viborspec_model.dart';

class ViborspecWidget extends StatefulWidget {
  const ViborspecWidget({
    super.key,
    required this.zakaz,
  });

  final DocumentReference? zakaz;

  @override
  State<ViborspecWidget> createState() => _ViborspecWidgetState();
}

class _ViborspecWidgetState extends State<ViborspecWidget> {
  late ViborspecModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ViborspecModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 32.0),
      child: FutureBuilder<ZakazRecord>(
        future: (_model.documentRequestCompleter ??= Completer<ZakazRecord>()
              ..complete(ZakazRecord.getDocumentOnce(widget.zakaz!)))
            .future,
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

          final card23InboxZakazRecord = snapshot.data!;

          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              boxShadow: [
                BoxShadow(
                  blurRadius: 7.0,
                  color: Color(0x2F1D2429),
                  offset: Offset(
                    0.0,
                    3.0,
                  ),
                )
              ],
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Padding(
              padding: EdgeInsets.all(12.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Align(
                    alignment: AlignmentDirectional(1.0, -1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 15.0, 10.0),
                      child: Container(
                        width: 30.0,
                        height: 30.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          shape: BoxShape.circle,
                        ),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'VIBORSPEC_COMP_Icon_mpfkbp4z_ON_TAP');
                            logFirebaseEvent('Icon_bottom_sheet');
                            Navigator.pop(context);
                          },
                          child: Icon(
                            Icons.close,
                            color: Colors.black,
                            size: 24.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 12.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Flexible(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'VIBORSPEC_COMP_Text_xhbxrak4_ON_TAP');
                                      logFirebaseEvent('Text_navigate_to');

                                      context.pushNamed(
                                        ZakazZakaz4ikWidget.routeName,
                                        queryParameters: {
                                          'zakaz': serializeParam(
                                            card23InboxZakazRecord.reference,
                                            ParamType.DocumentReference,
                                          ),
                                        }.withoutNulls,
                                        extra: <String, dynamic>{
                                          kTransitionInfoKey: TransitionInfo(
                                            hasTransition: true,
                                            transitionType:
                                                PageTransitionType.fade,
                                            duration: Duration(milliseconds: 0),
                                          ),
                                        },
                                      );
                                    },
                                    child: Text(
                                      card23InboxZakazRecord.name,
                                      style: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .override(
                                            font: GoogleFonts.rubik(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 12.0, 0.0),
                              child: Builder(
                                builder: (context) {
                                  final otklik = card23InboxZakazRecord
                                      .oplativshie
                                      .toList();
                                  if (otklik.isEmpty) {
                                    return IsnotWidget(
                                      isnt: 2,
                                    );
                                  }

                                  return ListView.builder(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount: otklik.length,
                                    itemBuilder: (context, otklikIndex) {
                                      final otklikItem = otklik[otklikIndex];
                                      return Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 8.0),
                                        child: FutureBuilder<UsersRecord>(
                                          future: UsersRecord.getDocumentOnce(
                                              otklikItem),
                                          builder: (context, snapshot) {
                                            // Customize what your widget looks like when it's loading.
                                            if (!snapshot.hasData) {
                                              return Center(
                                                child: SizedBox(
                                                  width: 50.0,
                                                  height: 50.0,
                                                  child:
                                                      CircularProgressIndicator(
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                            Color>(
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }

                                            final containerUsersRecord =
                                                snapshot.data!;

                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                logFirebaseEvent(
                                                    'VIBORSPEC_COMP_Container_d6baezzq_ON_TAP');
                                                logFirebaseEvent(
                                                    'Container_navigate_to');

                                                context.pushNamed(
                                                  ProfileWidget.routeName,
                                                  queryParameters: {
                                                    'user': serializeParam(
                                                      containerUsersRecord
                                                          .reference,
                                                      ParamType
                                                          .DocumentReference,
                                                    ),
                                                  }.withoutNulls,
                                                  extra: <String, dynamic>{
                                                    kTransitionInfoKey:
                                                        TransitionInfo(
                                                      hasTransition: true,
                                                      transitionType:
                                                          PageTransitionType
                                                              .fade,
                                                      duration: Duration(
                                                          milliseconds: 0),
                                                    ),
                                                  },
                                                );
                                              },
                                              child: Container(
                                                width: double.infinity,
                                                height: 64.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondary,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          12.0, 8.0, 12.0, 8.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Container(
                                                        width: 32.0,
                                                        height: 32.0,
                                                        clipBehavior:
                                                            Clip.antiAlias,
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Image.network(
                                                          valueOrDefault<
                                                              String>(
                                                            containerUsersRecord
                                                                .photoUrl,
                                                            'https://firebasestorage.googleapis.com/v0/b/pomosh-na-dom.appspot.com/o/foto%2FtqqpSHs1F-w.jpg?alt=media&token=317cc0b6-0d87-484b-89f6-5c6730790087',
                                                          ),
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      12.0,
                                                                      0.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                containerUsersRecord
                                                                    .displayName,
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .rubik(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            4.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Text(
                                                                  containerUsersRecord
                                                                      .email,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        font: GoogleFonts
                                                                            .rubik(
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontStyle,
                                                                        ),
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondaryBackground,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontStyle,
                                                                      ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              logFirebaseEvent(
                                                                  'VIBORSPEC_COMP_Icon_d48c6ot5_ON_TAP');
                                                              logFirebaseEvent(
                                                                  'Icon_backend_call');

                                                              await card23InboxZakazRecord
                                                                  .reference
                                                                  .update({
                                                                ...createZakazRecordData(
                                                                  otdan: containerUsersRecord
                                                                      .reference,
                                                                  waiting:
                                                                      false,
                                                                ),
                                                                ...mapToFirestore(
                                                                  {
                                                                    'oplativshie':
                                                                        FieldValue
                                                                            .delete(),
                                                                    'otklik':
                                                                        FieldValue
                                                                            .delete(),
                                                                  },
                                                                ),
                                                              });
                                                              logFirebaseEvent(
                                                                  'Icon_refresh_database_request');
                                                              safeSetState(() =>
                                                                  _model.documentRequestCompleter =
                                                                      null);
                                                              await _model
                                                                  .waitForDocumentRequestCompleted();
                                                              logFirebaseEvent(
                                                                  'Icon_update_component_state');
                                                              _model.addToUserChat(
                                                                  card23InboxZakazRecord
                                                                      .creator!);
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'Icon_update_component_state');
                                                              _model.addToUserChat(
                                                                  containerUsersRecord
                                                                      .reference);
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'Icon_backend_call');

                                                              var chatsRecordReference =
                                                                  ChatsRecord
                                                                      .collection
                                                                      .doc();
                                                              await chatsRecordReference
                                                                  .set({
                                                                ...createChatsRecordData(
                                                                  userA: containerUsersRecord
                                                                      .reference,
                                                                  userB: card23InboxZakazRecord
                                                                      .creator,
                                                                  lastMessage:
                                                                      'Детали',
                                                                  lastMessageTime:
                                                                      getCurrentTimestamp,
                                                                  lastMessageSentBy:
                                                                      containerUsersRecord
                                                                          .reference,
                                                                  zakaz: card23InboxZakazRecord
                                                                      .reference,
                                                                ),
                                                                ...mapToFirestore(
                                                                  {
                                                                    'users': _model
                                                                        .userChat,
                                                                    'last_message_seen_by':
                                                                        [
                                                                      containerUsersRecord
                                                                          .reference
                                                                    ],
                                                                  },
                                                                ),
                                                              });
                                                              _model.chat =
                                                                  ChatsRecord
                                                                      .getDocumentFromData({
                                                                ...createChatsRecordData(
                                                                  userA: containerUsersRecord
                                                                      .reference,
                                                                  userB: card23InboxZakazRecord
                                                                      .creator,
                                                                  lastMessage:
                                                                      'Детали',
                                                                  lastMessageTime:
                                                                      getCurrentTimestamp,
                                                                  lastMessageSentBy:
                                                                      containerUsersRecord
                                                                          .reference,
                                                                  zakaz: card23InboxZakazRecord
                                                                      .reference,
                                                                ),
                                                                ...mapToFirestore(
                                                                  {
                                                                    'users': _model
                                                                        .userChat,
                                                                    'last_message_seen_by':
                                                                        [
                                                                      containerUsersRecord
                                                                          .reference
                                                                    ],
                                                                  },
                                                                ),
                                                              }, chatsRecordReference);
                                                              logFirebaseEvent(
                                                                  'Icon_backend_call');

                                                              var chatMessagesRecordReference1 =
                                                                  ChatMessagesRecord
                                                                      .collection
                                                                      .doc();
                                                              await chatMessagesRecordReference1
                                                                  .set(
                                                                      createChatMessagesRecordData(
                                                                user:
                                                                    card23InboxZakazRecord
                                                                        .creator,
                                                                chat: _model
                                                                    .chat
                                                                    ?.reference,
                                                                text:
                                                                    '${card23InboxZakazRecord.name}, ${card23InboxZakazRecord.city}, ${card23InboxZakazRecord.description}',
                                                                timestamp:
                                                                    getCurrentTimestamp,
                                                              ));
                                                              _model.deatailszakaz =
                                                                  ChatMessagesRecord
                                                                      .getDocumentFromData(
                                                                          createChatMessagesRecordData(
                                                                            user:
                                                                                card23InboxZakazRecord.creator,
                                                                            chat:
                                                                                _model.chat?.reference,
                                                                            text:
                                                                                '${card23InboxZakazRecord.name}, ${card23InboxZakazRecord.city}, ${card23InboxZakazRecord.description}',
                                                                            timestamp:
                                                                                getCurrentTimestamp,
                                                                          ),
                                                                          chatMessagesRecordReference1);
                                                              logFirebaseEvent(
                                                                  'Icon_backend_call');

                                                              var chatMessagesRecordReference2 =
                                                                  ChatMessagesRecord
                                                                      .collection
                                                                      .doc();
                                                              await chatMessagesRecordReference2
                                                                  .set(
                                                                      createChatMessagesRecordData(
                                                                user: containerUsersRecord
                                                                    .reference,
                                                                chat: _model
                                                                    .chat
                                                                    ?.reference,
                                                                text:
                                                                    '${containerUsersRecord.displayName}, ${containerUsersRecord.email}, ${containerUsersRecord.company}, ${containerUsersRecord.obrazovanie}, ${containerUsersRecord.opit}, ${containerUsersRecord.payments}',
                                                                timestamp:
                                                                    getCurrentTimestamp,
                                                              ));
                                                              _model.deatailsispolnitel =
                                                                  ChatMessagesRecord
                                                                      .getDocumentFromData(
                                                                          createChatMessagesRecordData(
                                                                            user:
                                                                                containerUsersRecord.reference,
                                                                            chat:
                                                                                _model.chat?.reference,
                                                                            text:
                                                                                '${containerUsersRecord.displayName}, ${containerUsersRecord.email}, ${containerUsersRecord.company}, ${containerUsersRecord.obrazovanie}, ${containerUsersRecord.opit}, ${containerUsersRecord.payments}',
                                                                            timestamp:
                                                                                getCurrentTimestamp,
                                                                          ),
                                                                          chatMessagesRecordReference2);
                                                              logFirebaseEvent(
                                                                  'Icon_update_component_state');
                                                              _model.userChat =
                                                                  [];
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'Icon_close_dialog_drawer_etc');
                                                              Navigator.pop(
                                                                  context);

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            child: Icon(
                                                              Icons
                                                                  .check_rounded,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primaryBackground,
                                                              size: 24.0,
                                                            ),
                                                          ),
                                                          InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              logFirebaseEvent(
                                                                  'VIBORSPEC_COMP_Icon_vvdc7rl0_ON_TAP');
                                                              logFirebaseEvent(
                                                                  'Icon_backend_call');

                                                              await card23InboxZakazRecord
                                                                  .reference
                                                                  .update({
                                                                ...mapToFirestore(
                                                                  {
                                                                    'otklik':
                                                                        FieldValue
                                                                            .arrayRemove([
                                                                      containerUsersRecord
                                                                          .reference
                                                                    ]),
                                                                    'oplativshie':
                                                                        FieldValue
                                                                            .arrayRemove([
                                                                      containerUsersRecord
                                                                          .reference
                                                                    ]),
                                                                  },
                                                                ),
                                                              });
                                                              logFirebaseEvent(
                                                                  'Icon_refresh_database_request');
                                                              safeSetState(() =>
                                                                  _model.documentRequestCompleter =
                                                                      null);
                                                              await _model
                                                                  .waitForDocumentRequestCompleted();
                                                            },
                                                            child: Icon(
                                                              Icons
                                                                  .close_rounded,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .success,
                                                              size: 24.0,
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 10.0)),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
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
  }
}

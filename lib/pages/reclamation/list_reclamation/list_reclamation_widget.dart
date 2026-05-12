import '/auth/firebase_auth/auth_util.dart';
import 'package:pawtech_1/backend/backend.dart';
import 'package:pawtech_1/backend/schema/enums/enums.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_icon_button.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_theme.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:pawtech_1/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_reclamation_model.dart';
export 'list_reclamation_model.dart';

/// Colors:
/// Primary: Orange (#FF6F00)
/// Background: White (#FFFFFF)
/// Accent: Light Orange (#FFA726)
/// Text: Dark Gray
///
/// Page 1: Reclamation List
///
/// AppBar "My Reclamations" (orange background, white text)
/// List of cards (rounded, shadow)
/// Each card: title (bold), short description, status badge (orange=Pending,
/// green=Resolved, red=Rejected), priority chip
/// Icons: edit (pencil), delete (trash)
/// Floating Action Button "+" (orange) to create new reclamation
class ListReclamationWidget extends StatefulWidget {
  const ListReclamationWidget({super.key});

  static String routeName = 'ListReclamation';
  static String routePath = '/listReclamation';

  @override
  State<ListReclamationWidget> createState() => _ListReclamationWidgetState();
}

class _ListReclamationWidgetState extends State<ListReclamationWidget> {
  late ListReclamationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListReclamationModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.white,
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            context.pushNamed(AddReclamationWidget.routeName);
          },
          backgroundColor: Color(0xFFFF6F00),
          elevation: 4.0,
          child: Icon(
            Icons.add,
            color: Colors.white,
            size: 28.0,
          ),
        ),
        appBar: AppBar(
          backgroundColor: Color(0xFFFF6F00),
          automaticallyImplyLeading: false,
          title: Text(
            'My Reclamations',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.interTight(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
                  color: Colors.white,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
              child: FlutterFlowIconButton(
                borderRadius: 20.0,
                buttonSize: 40.0,
                icon: Icon(
                  Icons.search_rounded,
                  color: Colors.white,
                  size: 24.0,
                ),
                onPressed: () {
                  print('IconButton pressed ...');
                },
              ),
            ),
          ],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              StreamBuilder<List<ReclamationRecord>>(
                stream: queryReclamationRecord(),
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
                  List<ReclamationRecord> listViewReclamationRecordList =
                      snapshot.data!;

                  return ListView.separated(
                    padding: EdgeInsets.fromLTRB(
                      0,
                      16.0,
                      0,
                      80.0,
                    ),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: listViewReclamationRecordList.length,
                    separatorBuilder: (_, __) => SizedBox(height: 12.0),
                    itemBuilder: (context, listViewIndex) {
                      final listViewReclamationRecord =
                          listViewReclamationRecordList[listViewIndex];
                      return Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.pushNamed(
                              DetailsReclamationWidget.routeName,
                              queryParameters: {
                                'detailreclamation': serializeParam(
                                  listViewReclamationRecord,
                                  ParamType.Document,
                                ),
                                'eiditreclamation': serializeParam(
                                  listViewReclamationRecord.reference,
                                  ParamType.DocumentReference,
                                ),
                              }.withoutNulls,
                              extra: <String, dynamic>{
                                'detailreclamation': listViewReclamationRecord,
                              },
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 8.0,
                                  color: Color(0x1A000000),
                                  offset: Offset(
                                    0.0,
                                    2.0,
                                  ),
                                )
                              ],
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          dateTimeFormat(
                                              "MMMMEEEEd",
                                              listViewReclamationRecord
                                                  .dateSend!),
                                          style: FlutterFlowTheme.of(context)
                                              .titleMedium
                                              .override(
                                                font: GoogleFonts.interTight(
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleMedium
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF212121),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Opacity(
                                            opacity:
                                                listViewReclamationRecord.idu ==
                                                        currentUserUid
                                                    ? 1.0
                                                    : 0.0,
                                            child: FlutterFlowIconButton(
                                              borderRadius: 16.0,
                                              buttonSize: 32.0,
                                              icon: Icon(
                                                Icons.edit,
                                                color: Color(0xFFFF6F00),
                                                size: 18.0,
                                              ),
                                              onPressed: () async {
                                                if (listViewReclamationRecord
                                                        .idu ==
                                                    currentUserUid) {
                                                  context.pushNamed(
                                                    EditReclWidget.routeName,
                                                    queryParameters: {
                                                      'getReclamation':
                                                          serializeParam(
                                                        listViewReclamationRecord
                                                            .reference,
                                                        ParamType
                                                            .DocumentReference,
                                                      ),
                                                      'editReclamations':
                                                          serializeParam(
                                                        listViewReclamationRecord,
                                                        ParamType.Document,
                                                      ),
                                                    }.withoutNulls,
                                                    extra: <String, dynamic>{
                                                      'editReclamations':
                                                          listViewReclamationRecord,
                                                    },
                                                  );
                                                }
                                              },
                                            ),
                                          ),
                                          Opacity(
                                            opacity:
                                                listViewReclamationRecord.idu ==
                                                        currentUserUid
                                                    ? 1.0
                                                    : 0.0,
                                            child: FlutterFlowIconButton(
                                              borderRadius: 16.0,
                                              buttonSize: 32.0,
                                              icon: Icon(
                                                Icons.delete_outline,
                                                color: Color(0xFFE53935),
                                                size: 18.0,
                                              ),
                                              onPressed: () async {
                                                if (listViewReclamationRecord
                                                        .idu ==
                                                    currentUserUid) {
                                                  await listViewReclamationRecord
                                                      .reference
                                                      .delete();
                                                }
                                              },
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 4.0)),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 4.0, 0.0, 10.0),
                                    child: Text(
                                      listViewReclamationRecord.title,
                                      style: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                            ),
                                            color: Color(0xFF757575),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodySmall
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xFFE8F5E9),
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  10.0, 4.0, 10.0, 4.0),
                                          child: Text(
                                            listViewReclamationRecord.status,
                                            style: FlutterFlowTheme.of(context)
                                                .labelSmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontStyle,
                                                  ),
                                                  color: () {
                                                    if (listViewReclamationRecord
                                                            .status ==
                                                        Status.open.name) {
                                                      return FlutterFlowTheme
                                                              .of(context)
                                                          .error;
                                                    } else if (listViewReclamationRecord
                                                            .status ==
                                                        Status.resolved.name) {
                                                      return FlutterFlowTheme
                                                              .of(context)
                                                          .secondary;
                                                    } else {
                                                      return FlutterFlowTheme
                                                              .of(context)
                                                          .warning;
                                                    }
                                                  }(),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xFFFFECB3),
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  10.0, 4.0, 10.0, 4.0),
                                          child: Text(
                                            listViewReclamationRecord.priority,
                                            style: FlutterFlowTheme.of(context)
                                                .labelSmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFFE65100),
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

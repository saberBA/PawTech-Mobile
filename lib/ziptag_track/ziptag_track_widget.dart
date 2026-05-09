import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ziptag_track_model.dart';
export 'ziptag_track_model.dart';

class ZiptagTrackWidget extends StatefulWidget {
  const ZiptagTrackWidget({super.key});

  static String routeName = 'ziptag_track';
  static String routePath = '/ziptagTrack';

  @override
  State<ZiptagTrackWidget> createState() => _ZiptagTrackWidgetState();
}

class _ZiptagTrackWidgetState extends State<ZiptagTrackWidget> {
  late ZiptagTrackModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZiptagTrackModel());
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
        backgroundColor: Color(0xFFF5F5F5),
        appBar: AppBar(
          backgroundColor: Color(0xFFFFF5F0),
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.black,
              size: 30.0,
            ),
            onPressed: () async {
              context.pushNamed(TableWidget.routeName);
            },
          ),
          actions: [],
          centerTitle: true,
          elevation: 10.0,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: 424.4,
              height: 739.15,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
              child: Container(
                width: 600.0,
                height: 600.0,
                child: custom_widgets.MqttMapWidget(
                  width: 600.0,
                  height: 800.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

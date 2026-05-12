import 'package:pawtech_1/backend/backend.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_icon_button.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_theme.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:pawtech_1/index.dart';
import 'stations_widget.dart' show StationsWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StationsModel extends FlutterFlowModel<StationsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for searchstation widget.
  FocusNode? searchstationFocusNode;
  TextEditingController? searchstationTextController;
  String? Function(BuildContext, String?)? searchstationTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchstationFocusNode?.dispose();
    searchstationTextController?.dispose();
  }
}

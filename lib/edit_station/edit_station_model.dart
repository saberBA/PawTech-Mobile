import 'package:pawtech_1/backend/backend.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_drop_down.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_icon_button.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_theme.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_widgets.dart';
import 'package:pawtech_1/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:pawtech_1/index.dart';
import 'edit_station_widget.dart' show EditStationWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditStationModel extends FlutterFlowModel<EditStationWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - Read Document] action in edit_station widget.
  ObservationStationRecord? getObservation;
  // State field(s) for stationname widget.
  FocusNode? stationnameFocusNode;
  TextEditingController? stationnameTextController;
  String? Function(BuildContext, String?)? stationnameTextControllerValidator;
  String? _stationnameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'e.g. Central Park Station is required';
    }

    if (val.length > 20) {
      return 'Maximum 20 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for stationcode widget.
  FocusNode? stationcodeFocusNode;
  TextEditingController? stationcodeTextController;
  String? Function(BuildContext, String?)? stationcodeTextControllerValidator;
  String? _stationcodeTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '123456 is required';
    }

    if (val.length < 0) {
      return 'Requires at least 0 characters.';
    }
    if (val.length > 6) {
      return 'Maximum 6 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for zone widget.
  FocusNode? zoneFocusNode;
  TextEditingController? zoneTextController;
  String? Function(BuildContext, String?)? zoneTextControllerValidator;
  String? _zoneTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'ghazela_nord is required';
    }

    if (val.length < 5) {
      return 'Requires at least 5 characters.';
    }
    if (val.length > 12) {
      return 'Maximum 12 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for status widget.
  String? statusValue;
  FormFieldController<String>? statusValueController;
  // State field(s) for Leaflet map widget.
  double? googleMapsLat;
  double? googleMapsLng;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;

  @override
  void initState(BuildContext context) {
    stationnameTextControllerValidator = _stationnameTextControllerValidator;
    stationcodeTextControllerValidator = _stationcodeTextControllerValidator;
    zoneTextControllerValidator = _zoneTextControllerValidator;
  }

  @override
  void dispose() {
    stationnameFocusNode?.dispose();
    stationnameTextController?.dispose();

    stationcodeFocusNode?.dispose();
    stationcodeTextController?.dispose();

    zoneFocusNode?.dispose();
    zoneTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController4?.dispose();
  }
}

import 'package:pawtech_1/flutter_flow/flutter_flow_calendar.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_choice_chips.dart';
import 'package:pawtech_1/backend/backend.dart';
import 'package:pawtech_1/backend/schema/enums/enums.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_drop_down.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_icon_button.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_theme.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_web_view.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_widgets.dart';
import 'package:pawtech_1/flutter_flow/form_field_controller.dart';
import 'package:pawtech_1/index.dart';
import '/backend/api_requests/api_calls.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'listeconsultations_widget.dart' show ListeconsultationsWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ListeconsultationsModel
    extends FlutterFlowModel<ListeconsultationsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for recherche widget.
  FocusNode? rechercheFocusNode;
  TextEditingController? rechercheTextController;
  String? Function(BuildContext, String?)? rechercheTextControllerValidator;
  // Stores action output result for [Backend Call - API (sms)] action in Button widget.
  ApiCallResponse? apiResult5ib;
  // Stores action output result for [Backend Call - API (analyzeDiagnostic)] action in Button widget.
  ApiCallResponse? apiResultidh;
  // Stores action output result for [Custom Action - analyzeDiagnostic] action in Button widget.
  dynamic? result;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    rechercheFocusNode?.dispose();
    rechercheTextController?.dispose();
  }
}

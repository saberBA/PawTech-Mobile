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
import 'dart:ui';
import 'modifier_c_widget.dart' show ModifierCWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ModifierCModel extends FlutterFlowModel<ModifierCWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // State field(s) for Type widget.
  String? typeValue;
  FormFieldController<String>? typeValueController;
  // State field(s) for Diagnostic widget.
  FocusNode? diagnosticFocusNode;
  TextEditingController? diagnosticTextController;
  String? Function(BuildContext, String?)? diagnosticTextControllerValidator;
  String? _diagnosticTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Le champs diagnostic est obligatoire';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 50) {
      return 'Maximum 50 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for traitement widget.
  FocusNode? traitementFocusNode;
  TextEditingController? traitementTextController;
  String? Function(BuildContext, String?)? traitementTextControllerValidator;
  String? _traitementTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Le champs traitement est obligatoire';
    }

    if (val.length < 10) {
      return 'Requires at least 10 characters.';
    }
    if (val.length > 50) {
      return 'Maximum 50 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
    diagnosticTextControllerValidator = _diagnosticTextControllerValidator;
    traitementTextControllerValidator = _traitementTextControllerValidator;
  }

  @override
  void dispose() {
    diagnosticFocusNode?.dispose();
    diagnosticTextController?.dispose();

    traitementFocusNode?.dispose();
    traitementTextController?.dispose();
  }
}


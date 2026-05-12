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
import 'modifier_s_widget.dart' show ModifierSWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ModifierSModel extends FlutterFlowModel<ModifierSWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for updateCal widget.
  DateTimeRange? updateCalSelectedDay;
  // State field(s) for updateSuivi widget.
  String? updateSuiviValue;
  FormFieldController<String>? updateSuiviValueController;
  // State field(s) for updateEtat widget.
  FocusNode? updateEtatFocusNode;
  TextEditingController? updateEtatTextController;
  String? Function(BuildContext, String?)? updateEtatTextControllerValidator;
  String? _updateEtatTextControllerValidator(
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

  // State field(s) for updateRec widget.
  FocusNode? updateRecFocusNode;
  TextEditingController? updateRecTextController;
  String? Function(BuildContext, String?)? updateRecTextControllerValidator;
  String? _updateRecTextControllerValidator(BuildContext context, String? val) {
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
    updateCalSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
    updateEtatTextControllerValidator = _updateEtatTextControllerValidator;
    updateRecTextControllerValidator = _updateRecTextControllerValidator;
  }

  @override
  void dispose() {
    updateEtatFocusNode?.dispose();
    updateEtatTextController?.dispose();

    updateRecFocusNode?.dispose();
    updateRecTextController?.dispose();
  }
}


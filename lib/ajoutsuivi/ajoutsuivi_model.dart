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
import 'ajoutsuivi_widget.dart' show AjoutsuiviWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AjoutsuiviModel extends FlutterFlowModel<AjoutsuiviWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // State field(s) for selectioncons widget.
  ConsultationType? selectionconsValue;
  FormFieldController<ConsultationType>? selectionconsValueController;
  // State field(s) for typesuivi widget.
  ConsultationType? typesuiviValue;
  FormFieldController<ConsultationType>? typesuiviValueController;
  // State field(s) for etat widget.
  FocusNode? etatFocusNode;
  TextEditingController? etatTextController;
  String? Function(BuildContext, String?)? etatTextControllerValidator;
  String? _etatTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Le champs diagnostic est obligaoire';
    }

    if (val.length < 10) {
      return 'Requires at least 10 characters.';
    }

    return null;
  }

  // State field(s) for recommandation widget.
  FocusNode? recommandationFocusNode;
  TextEditingController? recommandationTextController;
  String? Function(BuildContext, String?)?
      recommandationTextControllerValidator;
  String? _recommandationTextControllerValidator(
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

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  SuiviRecord? add;

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
    etatTextControllerValidator = _etatTextControllerValidator;
    recommandationTextControllerValidator =
        _recommandationTextControllerValidator;
  }

  @override
  void dispose() {
    etatFocusNode?.dispose();
    etatTextController?.dispose();

    recommandationFocusNode?.dispose();
    recommandationTextController?.dispose();
  }
}


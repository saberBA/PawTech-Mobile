import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'dart:ui';
import 'package:project/';
import 'ajout_c_widget.dart' show AjoutCWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AjoutCModel extends FlutterFlowModel<AjoutCWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // State field(s) for Typeconsultation widget.
  Type? typeconsultationValue;
  FormFieldController<Type>? typeconsultationValueController;
  // State field(s) for numvet widget.
  FocusNode? numvetFocusNode;
  TextEditingController? numvetTextController;
  String? Function(BuildContext, String?)? numvetTextControllerValidator;
  // State field(s) for Diagnostic widget.
  FocusNode? diagnosticFocusNode;
  TextEditingController? diagnosticTextController;
  String? Function(BuildContext, String?)? diagnosticTextControllerValidator;
  String? _diagnosticTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Le champs diagnostic est obligaoire';
    }

    if (val.length < 10) {
      return 'Requires at least 10 characters.';
    }

    return null;
  }

  // State field(s) for Traitement widget.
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
    numvetFocusNode?.dispose();
    numvetTextController?.dispose();

    diagnosticFocusNode?.dispose();
    diagnosticTextController?.dispose();

    traitementFocusNode?.dispose();
    traitementTextController?.dispose();
  }
}


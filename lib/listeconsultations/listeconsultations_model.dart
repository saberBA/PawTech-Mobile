import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:project/';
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


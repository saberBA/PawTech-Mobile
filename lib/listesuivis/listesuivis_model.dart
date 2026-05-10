import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:project/';
import 'listesuivis_widget.dart' show ListesuivisWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ListesuivisModel extends FlutterFlowModel<ListesuivisWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for recherche widget.
  FocusNode? rechercheFocusNode;
  TextEditingController? rechercheTextController;
  String? Function(BuildContext, String?)? rechercheTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    rechercheFocusNode?.dispose();
    rechercheTextController?.dispose();
  }
}


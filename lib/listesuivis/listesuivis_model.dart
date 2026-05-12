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
import '/custom_code/actions/index.dart' as actions;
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


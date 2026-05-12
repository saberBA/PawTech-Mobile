import '/auth/firebase_auth/auth_util.dart';
import 'package:pawtech_1/backend/backend.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_calendar.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_drop_down.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_icon_button.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_theme.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_widgets.dart';
import 'package:pawtech_1/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:pawtech_1/index.dart';
import 'adddog_widget.dart' show AdddogWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AdddogModel extends FlutterFlowModel<AdddogWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  String? _nameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'e.g. Buddy, Max, Luna... is required';
    }

    if (val.length < 5) {
      return 'Requires at least 5 characters.';
    }
    if (val.length > 20) {
      return 'Maximum 20 characters allowed, currently ${val.length}.';
    }
    if (!RegExp(kTextValidatorUsernameRegex).hasMatch(val)) {
      return 'Must start with a letter and can only contain letters, digits and - or _.';
    }
    return null;
  }

  // State field(s) for breed widget.
  FocusNode? breedFocusNode;
  TextEditingController? breedTextController;
  String? Function(BuildContext, String?)? breedTextControllerValidator;
  String? _breedTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'e.g. Labrador, Poodle, Mixed... is required';
    }

    if (val.length < 5) {
      return 'Requires at least 5 characters.';
    }
    if (val.length > 30) {
      return 'Maximum 30 characters allowed, currently ${val.length}.';
    }
    if (!RegExp(kTextValidatorUsernameRegex).hasMatch(val)) {
      return 'Must start with a letter and can only contain letters, digits and - or _.';
    }
    return null;
  }

  // State field(s) for age widget.
  FocusNode? ageFocusNode;
  TextEditingController? ageTextController;
  String? Function(BuildContext, String?)? ageTextControllerValidator;
  String? _ageTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'age canot be null';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 30) {
      return 'Maximum 30 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for weight widget.
  FocusNode? weightFocusNode;
  TextEditingController? weightTextController;
  String? Function(BuildContext, String?)? weightTextControllerValidator;
  String? _weightTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'weight canot be null';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 50) {
      return 'Maximum 50 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for gender widget.
  String? genderValue;
  FormFieldController<String>? genderValueController;
  // State field(s) for size widget.
  String? sizeValue;
  FormFieldController<String>? sizeValueController;
  // State field(s) for health widget.
  String? healthValue;
  FormFieldController<String>? healthValueController;
  // State field(s) for adoption widget.
  String? adoptionValue;
  FormFieldController<String>? adoptionValueController;
  // State field(s) for CheckboxListTile widget.
  bool? checkboxListTileValue;
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;

  @override
  void initState(BuildContext context) {
    nameTextControllerValidator = _nameTextControllerValidator;
    breedTextControllerValidator = _breedTextControllerValidator;
    ageTextControllerValidator = _ageTextControllerValidator;
    weightTextControllerValidator = _weightTextControllerValidator;
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    breedFocusNode?.dispose();
    breedTextController?.dispose();

    ageFocusNode?.dispose();
    ageTextController?.dispose();

    weightFocusNode?.dispose();
    weightTextController?.dispose();
  }
}

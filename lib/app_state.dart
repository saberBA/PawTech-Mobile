import 'package:flutter/material.dart';
import 'package:project/';
import 'package:project/';
import 'package:project/';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _search = '';
  String get search => _search;
  set search(String value) {
    _search = value;
  }

  dynamic _temporaireJSON;
  dynamic get temporaireJSON => _temporaireJSON;
  set temporaireJSON(dynamic value) {
    _temporaireJSON = value;
  }
}


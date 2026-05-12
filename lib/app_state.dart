import 'package:flutter/material.dart';
import 'package:pawtech_1/backend/backend.dart';
import 'package:pawtech_1/backend/schema/enums/enums.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pawtech_1/flutter_flow/flutter_flow_util.dart';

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

  bool _searchactive = false;
  bool get searchactive => _searchactive;
  set searchactive(bool value) {
    _searchactive = value;
  }

  String _searchstation = '';
  String get searchstation => _searchstation;
  set searchstation(String value) {
    _searchstation = value;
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

  List<DocumentReference> _favorite = [];
  List<DocumentReference> get favorite => _favorite;
  set favorite(List<DocumentReference> value) {
    _favorite = value;
  }

  void addToFavorite(DocumentReference value) {
    favorite.add(value);
    notifyListeners();
  }

  void removeFromFavorite(DocumentReference value) {
    favorite.remove(value);
    notifyListeners();
  }

  List<DocumentReference> _cart = [];
  List<DocumentReference> get cart => _cart;
  set cart(List<DocumentReference> value) {
    _cart = value;
  }

  void addToCart(DocumentReference value) {
    cart.add(value);
    notifyListeners();
  }

  void removeFromCart(DocumentReference value) {
    cart.remove(value);
    notifyListeners();
  }

  void deleteCart() {
    cart = [];
    notifyListeners();
  }

  double _cartsum = 0.0;
  double get cartsum => _cartsum;
  set cartsum(double value) {
    _cartsum = value;
    notifyListeners();
  }

  String? _returncartprice(String productRef) {
    return null;
  }

  double _size = 0;
  double get size => _size;
  set size(double value) {
    _size = value;
  }

  bool _isLiked = false;
  bool get isLiked => _isLiked;
  set isLiked(bool value) {
    _isLiked = value;
  }

  bool fillRatePercent(int index) => false;
  int ratioPrc(int a, int b) => 0;
  Map<String, dynamic> eventsToJson(List<dynamic> events) => {};
}

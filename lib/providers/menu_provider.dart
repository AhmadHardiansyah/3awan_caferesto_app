import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../config/api.dart';
import '../models/menu_item.dart';

class MenuProvider extends ChangeNotifier {
  List<MenuItem> _menus = [];
  List<MenuItem> get menus => _menus;

  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchMenus() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(ApiConfig.menus));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        _menus = data.map((e) => MenuItem.fromJson(e)).toList();
      } else {
        errorMessage = "Gagal memuat data (${response.statusCode})";
      }
    } catch (e) {
      errorMessage = "Tidak dapat terhubung ke server";
    }

    isLoading = false;
    notifyListeners();
  }

  MenuItem? getById(int id) {
    try {
      return _menus.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  List<MenuItem> filterByCategory(String category) {
    if (category.toLowerCase() == 'semua') {
      return _menus;
    }
    return _menus
        .where((m) => m.category.toLowerCase() == category.toLowerCase())
        .toList();
  }
}

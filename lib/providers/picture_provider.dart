import 'dart:convert';

import 'package:aifer_education_task/model/picture_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PictureProvider extends ChangeNotifier {
  List<PictureModel> _pictures = [];
  List<PictureModel> get pictures => _pictures;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? _error;
  String? get error => _error;

  Future fetchImages() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final response = await http.get(
        Uri.parse('https://picsum.photos/v2/list'),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        _pictures = data.map((e) => PictureModel.fromJson(e)).toList();
      } else {
        _error = "Failed to load images (Error: ${response.statusCode})";
      }
    } catch (e) {
      _error = "Check your internet connection.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

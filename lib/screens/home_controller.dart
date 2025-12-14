import 'package:api_integration/service/api_item.dart';
import 'package:api_integration/service/api_service.dart' show ApiService;
import 'package:api_integration/service/response_mapper.dart';
import 'package:flutter/material.dart';

class HomeController extends ChangeNotifier {
  final ApiService apiService;

  HomeController(this.apiService);

  bool loading = false;
  Object? data;
  String? error;

  Future<void> callApi(ApiItem item) async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      data = await apiService.get(
        item.endpoint,
        fromJson: (json) => mapResponse(item.responseType, json),
      );
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}

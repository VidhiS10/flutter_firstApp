import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:convert';

import 'model.dart';

class SevenWonderController extends GetxController {
  var wonders = <SevenWonder>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadSevenWonders();
  }

  Future<void> loadSevenWonders() async {
    try {
      isLoading.value = true;
      final jsonString =
      await rootBundle.loadString('assets/data/seven_wonders.json');
      final jsonList = jsonDecode(jsonString) as List;
      wonders.value =
          jsonList.map((w) => SevenWonder.fromJson(w)).toList();
    } catch (e) {
      print('Error loading seven wonders: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
import 'package:first_app/GetX/controller_binding_ex.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> Page1Controller());

    // Get.lazyPut(()=> page2Controller());
  }
}

class Page1Binding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> Page1Controller());
  }
}

class Page2Bindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> Page2Controller());
  }
}

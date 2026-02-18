import 'package:first_app/api_integration/modules/home/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../data/services/storage_services.dart';
import 'binding/home_binding.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init(); // ✅ initialize here

  Get.put(StorageServices()); // ✅ register service


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: HomeBinding(),
      home: HomeView(),
    );
  }
}

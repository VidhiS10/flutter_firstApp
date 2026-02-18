import 'package:first_app/GetX/ThirdPageNamedRoute.dart';
import 'package:first_app/GetX/first_page_named_route.dart';
import 'package:first_app/GetX/first_page_unnamed_routing.dart';
import 'package:first_app/GetX/obx_state_manage.dart';
import 'package:first_app/GetX/second_page_named_route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'all_binding.dart';
import 'binding_screens.dart';
import 'counter_page.dart';

class GetxHomePage extends StatelessWidget {
  const GetxHomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      getPages: [
        GetPage(name: '/page1', page: ()=> Page1(), binding: Page1Binding()),
        GetPage(name: '/page2', page: ()=> Page2(), binding: Page2Bindings())
      ],
      initialRoute: '/page1',

      // initialBinding: AllBinding(),
      title: "GetX Flutter",
      debugShowCheckedModeBanner: false,
      // home: Page1(),
    );
  }
}

class GetxHomePageNamedRoute extends StatelessWidget {
  const GetxHomePageNamedRoute({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "GetX Flutter",
      debugShowCheckedModeBanner: false,
      initialRoute: "first",
      getPages: [
        GetPage(name: "/first", page: ()=>FirstPageNamedRouting()),
        GetPage(name: "/second", page: ()=>SecondPageNamedRoute()),
        GetPage(name: "/third", page: ()=>ThirdPageNamedRouting()),
      ],
    );
  }
}
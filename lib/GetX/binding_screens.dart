import 'package:first_app/GetX/controller_binding_ex.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(Get.find<Page1Controller>().pageName),backgroundColor: Colors.indigo,),
      body: Center(
        child: ElevatedButton(
            onPressed: (){
              Get.toNamed('page2');
            },
            child: Text("Navigate to page2")
        ),
      ),
    );
  }
}

class Page2 extends StatelessWidget {
  const Page2({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(Get.find<Page2Controller>().Name),backgroundColor: Colors.indigo,),
      body: Center(
        child: ElevatedButton(
            onPressed: (){
              Get.toNamed('/page1');
            },
            child: Text("Navigate to page1")
        ),
      ),
    );
  }
}

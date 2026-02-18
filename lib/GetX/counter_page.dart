import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'counter_controller.dart';

class CounterPage extends StatelessWidget {

  // Create or find the controller
  final CounterController c = Get.put(CounterController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GetxController Example")),
      body: Center(
        child:
        // GetBuilder<CounterController>(
        //   init: CounterController(),
        //   builder: (controller) => Text(
        //       "Count: ${controller.count}",
        //       style: TextStyle(fontSize: 25),
        //     )
        // )


        // GetX<CounterController>(
        //   init: CounterController(),
        //   builder: (controller) =>
        //     Text(
        //       "Count: ${controller.count.value}",
        //       style: TextStyle(fontSize: 25),
        //     )
        // )

        Obx(() => Text(
          "Count: ${c.count}",
          style: TextStyle(fontSize: 25),
        )),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          // controller.increment();

          Get.find<CounterController>().increment();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

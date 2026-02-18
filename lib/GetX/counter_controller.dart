import 'package:get/get.dart';

class CounterController extends GetxController {
  // var count = 0;
  var count = 0.obs;

  void increment() {
    count++;
    update();
  }


  @override
  void onInit() {
    super.onInit();
    ever(count, (_) => print("Ever called"));
    once(count, (_) => print("Once called"));
    debounce(count, (_) => print("Debounce"), time: Duration(seconds: 1));
    interval(count, (_) => print("Interval"), time: Duration(seconds: 2));
  }
}

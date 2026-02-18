import 'package:get/get.dart';

class Page1Controller extends GetxController{

  String pageName ="page1";

  var count = 0.obs;

  increment()=>count++;
}


class Page2Controller extends GetxController{

  String Name ="page2";

  var count = 0.obs;

  increment()=>count++;
}
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class ListWheelScrollviewDemo extends StatelessWidget {
  // const ListWheelScrollviewDemo({super.key});

  var arrItem=[1,2,3,4,5,6,7,8,9,10,11,12];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("List Wheel ScrollView Example"),
      body: Center(
        child: ListWheelScrollView(
          itemExtent: 250, //define height
          children: arrItem.map((value)=>Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              color: Colors.indigo,
              child: Center(child: Text("$value", style: TextStyle(fontSize: 25),)),
            ),
          )).toList(),
        ),
      ),
    );
  }
}

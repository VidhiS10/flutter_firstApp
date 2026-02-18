import 'package:first_app/GetX/second_page_unname_routing.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThirdPageNamedRouting extends StatefulWidget{
  const ThirdPageNamedRouting({super.key});

  @override
  State<ThirdPageNamedRouting> createState() => _StateThirdNamed();
}

class _StateThirdNamed extends State<ThirdPageNamedRouting>{
 var data=Get.arguments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar("3rd Page Named Routing"),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.all(15),
                child: RichText(
                    textAlign: TextAlign.left,
                    text: TextSpan(
                      style: TextStyle(fontSize: 25, color: Colors.black),
                      children: [
                        TextSpan(text: 'Data: '),
                        TextSpan(text: data),
                      ],
                    )
                ),
              ),
              InkWell(
                child: Container(
                  height: 50,
                  width: 200,
                  color: Colors.indigo,
                  alignment: Alignment.center,
                  child: Text("Back"),
                ),
          
                onTap: (){
                  Get.back();
                },
              ),
              SizedBox(height: 20,),
            ],
          ),
        ),
    );
  }

}
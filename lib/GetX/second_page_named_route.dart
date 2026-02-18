import 'package:first_app/GetX/second_page_unname_routing.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecondPageNamedRoute extends StatefulWidget{
  const SecondPageNamedRoute({super.key});

  @override
  State<SecondPageNamedRoute> createState() => _StateSecondNamed();
}

class _StateSecondNamed extends State<SecondPageNamedRoute>{


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar("2nd Page Named Routing"),
        body: Center(
          child: Column(
            children: [
              Container(
                alignment: Alignment.centerLeft,
                margin: EdgeInsets.all(15),
                child: RichText(
                    textAlign: TextAlign.left,
                    text: TextSpan(
                      style: TextStyle(fontSize: 25, color: Colors.black),
                      children: [
                        TextSpan(text: '1.Get.toNamed with argument'),
                        TextSpan(text: '\n> Basic Navigation', style:TextStyle(fontSize: 16,)),
                        TextSpan(text: '\n> Pushes a new page onto the stack.\n> third page', style:TextStyle(fontSize: 16,) ),
                      ],
                    )
                ),
              ),
              SizedBox(height: 5,),
              InkWell(
                child: Container(
                  height: 50,
                  width: 200,
                  color: Colors.indigo,
                  alignment: Alignment.center,
                  child: Text("Tap"),
                ),

                onTap: (){
                  Get.toNamed("third", arguments: "From second page argument passed to third");
                },
              ),
              SizedBox(height: 20,),
              InkWell(
                child: Container(
                  height: 50,
                  width: 200,
                  color: Colors.pink,
                  alignment: Alignment.center,
                  child: Text("Back"),
                ),

                onTap: (){
                  Get.back();
                },
              ),
              SizedBox(height: 20,),

              Container(
                alignment: Alignment.centerLeft,
                margin: EdgeInsets.all(15),
                child: RichText(
                    textAlign: TextAlign.left,
                    text: TextSpan(
                      style: TextStyle(fontSize: 25, color: Colors.black),
                      children: [
                        TextSpan(text: '2.Get.offAll'),
                        TextSpan(text: '\n> Clear All Previous Pages', style:TextStyle(fontSize: 16,)),
                        TextSpan(text: '\n> Clears navigation stack and opens a new pages.', style:TextStyle(fontSize: 16,)),
                        TextSpan(text: '\n> first page', style:TextStyle(fontSize: 16,)),
                      ],
                    )
                ),
              ),
              SizedBox(height: 5,),
              InkWell(
                child: Container(
                  height: 50,
                  width: 200,
                  color: Colors.indigo,
                  alignment: Alignment.center,
                  child: Text("Tap"),
                ),

                onTap: (){
                  Get.offAllNamed("first");
                },
              ),

            ],
          ),
        )
    );
  }

}
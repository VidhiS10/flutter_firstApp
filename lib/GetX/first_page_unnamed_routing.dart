import 'package:first_app/GetX/second_page_unname_routing.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FirstPageUnnamedRouting extends StatefulWidget{
  const FirstPageUnnamedRouting({super.key});
  
  @override
  State<FirstPageUnnamedRouting> createState() => _StateFirstUnnamed();
}

class _StateFirstUnnamed extends State<FirstPageUnnamedRouting>{

  var Data="";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("1st Screen Un-named Routing"),
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              alignment: Alignment.centerLeft,
              margin: EdgeInsets.all(15),
              child: RichText(
                  textAlign: TextAlign.left,
                  text: TextSpan(
                    style: TextStyle(fontSize: 25, color: Colors.black),
                    children: [
                      TextSpan(text: '1.Get.to'),
                      TextSpan(text: '\n> Basic Navigation', style:TextStyle(fontSize: 16,)),
                      TextSpan(text: '\n> Pushes a new page onto the navigation stack.', style:TextStyle(fontSize: 16,) ),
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
                Get.to(SecondPageUnnamedRouting());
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
                      TextSpan(text: '2.Get.to with argument'),
                      TextSpan(text: '\n> Passing Data', style:TextStyle(fontSize: 16,)),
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
                Get.to(SecondPageUnnamedRouting(), arguments: "Get.to with Data");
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
                      TextSpan(text: '3.Get.offAll'),
                      TextSpan(text: '\n> Clear All Previous Pages', style:TextStyle(fontSize: 16,)),
                      TextSpan(text: '\n> Clears navigation stack and opens a new pages.', style:TextStyle(fontSize: 16,)),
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
                Get.offAll(SecondPageUnnamedRouting());
              },
            ),

            SizedBox(height: 20,),
            Text("Receive Data from last page", style: TextStyle(fontSize: 25, color: Colors.black)),
            InkWell(
              child: Container(
                height: 50,
                width: 200,
                color: Colors.indigo,
                alignment: Alignment.center,
                child: Text(Data),
              ),

              onTap: ()async{
                Data = await Get.to(SecondPageUnnamedRouting());
                setState(() {

                });
              },
            ),
            SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
  
}
import 'dart:async';

import 'package:first_app/AllWidgets/navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Splashscreen extends StatefulWidget{
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState()=> _StateSplash();
}

class _StateSplash extends State<Splashscreen>{

  @override
  void initState() {
    super.initState();

    Timer(
      Duration(seconds: 5),
      (){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context)=> NavigatorTypes())
        );
      }
    );

  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: Container(
      color: Colors.black26,
       alignment: Alignment.center,
       child: Text("Splash Screen", style: TextStyle(fontSize: 40),),
     ),
   );
  }

}
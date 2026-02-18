import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class column_widget extends StatefulWidget {
  const column_widget({super.key});

  @override
  State<column_widget> createState()=> _ColumnState();
}

class _ColumnState extends State<column_widget>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:customAppBar("Column Layout"),


      body: Container(
        width: 400,
        height: 600,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("1st Column", style: TextStyle(fontSize: 20),),
            Text("2nd Column", style: TextStyle(fontSize: 20),),
            Text("3rd Column", style: TextStyle(fontSize: 20),),
            Text("4th Column", style: TextStyle(fontSize: 20),),
            Text("5th Column", style: TextStyle(fontSize: 20),),
            
          ],

        ),
      ),
    );
  }
}
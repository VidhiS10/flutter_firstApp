import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class row_widget extends StatefulWidget {
  const row_widget({super.key});

  @override
  State<row_widget> createState()=> _RowState();
}

class _RowState extends State<row_widget>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: customAppBar("Row layout"),


      body: Container(
        width: 400,
        height: 600,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text("1st Row", style: TextStyle(fontSize: 20),),
            Text("2nd Row", style: TextStyle(fontSize: 20),),
            Text("3rd Row", style: TextStyle(fontSize: 20),),

          ],

        ),
      ),
    );
  }
}
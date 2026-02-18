import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class ScrollviewExample extends StatefulWidget {
  const ScrollviewExample({super.key});

  @override
  State<ScrollviewExample> createState()=> _StateScrollview();
}

class _StateScrollview extends State<ScrollviewExample>{
  Widget build(BuildContext context){
    return Scaffold(
      appBar:customAppBar("ScrollView Layout"),
      body: Padding(
          padding: EdgeInsets.all(0.5),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                  padding: EdgeInsets.all(20),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child:Row(
                    children: [
                      Container(
                        width: 200,
                        height: 250,
                        margin: EdgeInsets.only(right: 15),
                        color: Colors.cyan,
                      ),
                      Container(
                        width: 200,
                        height: 250,
                        margin: EdgeInsets.only(right: 15),
                        color: Colors.indigo,
                      ),
                      Container(
                        width: 200,
                        height: 250,
                        margin: EdgeInsets.only(right: 15),
                        color: Colors.blueAccent,
                      ),Container(
                        height: 250,
                        width: 200,
                        margin: EdgeInsets.only(right: 15),
                        color: Colors.blue,
                      ),
                      Container(
                        height: 250,
                        width: 200,
                        margin: EdgeInsets.only(right: 15),
                        color: Colors.indigoAccent,
                      ),Container(
                        height: 250,
                        width: 200,
                        margin: EdgeInsets.only(right: 15),
                        color: Colors.lightBlue,
                      ),

                    ],
                  ) ,
                ),
              ),
              Container(
                height: 250,
                margin: EdgeInsets.only(bottom: 15),
                color: Colors.cyan,
              ),
              Container(
                height: 250,
                margin: EdgeInsets.only(bottom: 15),
                color: Colors.indigo,
              ),
              Container(
                height: 250,
                margin: EdgeInsets.only(bottom: 15),
                color: Colors.blueAccent,
              ),Container(
                height: 250,
                margin: EdgeInsets.only(bottom: 15),
                color: Colors.blue,
              ),
              Container(
                height: 250,
                margin: EdgeInsets.only(bottom: 15),
                color: Colors.indigoAccent,
              ),Container(
                height: 250,
                margin: EdgeInsets.only(bottom: 15),
                color: Colors.lightBlue,
              ),

            ],

          ),
        ),
      ),
    );
  }
}
// import 'package:flutter/cupertino.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class Stacklayout extends StatefulWidget {
  const Stacklayout({super.key});

  State<Stacklayout> createState()=> _StateStack();
}

class _StateStack extends State<Stacklayout>{
  Widget build(BuildContext context){
    return Scaffold(
      appBar: customAppBar("Stack Layout"),
      body: Column(
        children: [
          Container(
            width: 300,
            margin: EdgeInsets.all(5),
            height: 300,
            child: Stack(
              children: [
                Container(
                  width: 300,
                  height: 300,
                  color: Colors.cyan,
                ),
                Container(
                    width: 250,
                    height: 250,
                    color: Colors.black12
                ),
                Container(
                    width: 200,
                    height: 200,
                    color: Colors.blueGrey
                ),
                Positioned(
                  left: 21,
                  top: 21,
                  child: Container(
                      width: 150,
                      height: 50,
                      color: Colors.black12
                  ),
                )

              ],
            ),
          ),//end children1 of column
          Container(
            width: 300,
            margin: EdgeInsets.all(5),
            height: 400,
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/krishna.png',
                  fit: BoxFit.fitWidth,
                  width: 300,
                ),
                Positioned(
                  top: 15,
                  right: 20 ,
                  child: Container(
                    width: 50,
                    height: 50,
                    color: Colors.black12,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed:  (){},
                          icon: Icon(Icons.star),
                          color: Color(0xC5FF8000),
                          iconSize: 35,
                          tooltip: 'star',
                          padding: EdgeInsets.all(5),
                          alignment: Alignment.center ,
                        ),

                      ],
                    ),
                  ),
                )


              ],
            ),
          ),


        ],
      )
    );
  }
}
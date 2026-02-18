import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

class appbar_widget extends StatefulWidget{
  const appbar_widget({super.key});

  @override
  State<appbar_widget> createState()=> _appbarState();
}

class _appbarState extends State<appbar_widget>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        // systemOverlayStyle: SystemUiOverlayStyle.light,
        title: Text("Scafflod AppBar "),
        backgroundColor: Color(0xfa2c5f4f),
        foregroundColor: Color(0xffffffff),
        // centerTitle: true, // title at center
        titleSpacing: 20,// starting padding
        // toolbarHeight: 80,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            // topRight: Radius.circular(50),
            //   topLeft: Radius.circular(15),
              bottomRight: Radius.circular(10),
              bottomLeft: Radius.circular(10)),
        ),
        actions: <Widget>[
          IconButton(
              onPressed: (){print("icon search clicked");},
              tooltip: 'searchIcon',
              icon: Icon(Icons.search)),
          IconButton(
              onPressed: (){print("icon image search clicked");},
              tooltip: 'ImageSearch',
              icon: Icon(Icons.image_search))
        ],

      ),
      body: Center(
        child: Text("appBar example", style: TextStyle(
          fontSize: 24

        )),
      ),
    );
  }
}


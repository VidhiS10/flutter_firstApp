import 'package:flutter/material.dart';

// void main(){
//   runApp(const MaterialAppExample());
// }

class MaterialAppExample extends StatelessWidget{
  const MaterialAppExample({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: "Practice App",

      theme: ThemeData(primarySwatch: Colors.purple),
      darkTheme: ThemeData(primarySwatch: Colors.grey),
      color: Colors.deepOrangeAccent,
      supportedLocales: {const Locale('en', '')},
      debugShowCheckedModeBanner: false,



      //home property
      home: Scaffold(
        appBar: AppBar(
          title: Text("Material App", style: TextStyle(color: Colors.white) ),
          backgroundColor: Colors.indigo,
        ),
        body: Center(
          child: Text("Example of material app!", style: TextStyle(fontSize: 25),),
        ),
      ),

    );
  }
}
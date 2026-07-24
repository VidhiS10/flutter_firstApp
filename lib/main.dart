import 'package:first_app/AllWidgets/home_widget.dart';
import 'package:first_app/AllWidgets/navigator.dart';
import 'package:first_app/GetX/getx_home_page.dart';
import 'package:first_app/Screen/implicit_animation.dart';
import 'package:first_app/Screen/splashscreen.dart';
import 'package:first_app/animation/home_animation.dart';
import 'package:first_app/home_screen.dart';
import 'package:first_app/office/sevenWonder/view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_getx_widget.dart';
import 'AllWidgets/layout_builder.dart';
import 'AllWidgets/texfieldscreen.dart';
import 'GetX/getx_internationalisation.dart';
import 'Layout/home_layout.dart';



void main() {
  runApp(OfficeWork());
  // runApp(MyApp());
}

class OfficeWork extends StatelessWidget {
  const OfficeWork({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(

      // initialBinding: AllBinding(),
      title: "office work",
      debugShowCheckedModeBanner: false,
      home: SevenWondersScreen(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.blue),
      ),

      home: HomeScreen(),

      // home: Splashscreen(),
    );
  }
}

class TextWidget extends StatefulWidget{
  const TextWidget({super.key});

  @override
  State<TextWidget> createState() => _TextState();
}

class _TextState extends State<TextWidget>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text("Text Widget"),
        ),
      body: Center(
        child: Text("Text widget with style",
          style: TextStyle(
            color: Colors.blueAccent,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            backgroundColor: Colors.black12
          ),),
      )
    );
  }
}


//////////////////////////////////////////////////////////////////////
/*statefull widget*/
class Counter extends StatefulWidget{
  const Counter({super.key}) ;

  @override
  State<Counter> createState()=> _CounterState();
}

class _CounterState extends State<Counter>{

  int count=0;

  void increment(){
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title: Text("Stateful widget"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Counter: $count",style: const TextStyle(fontSize: 20)),
          ElevatedButton(
              onPressed: increment,
              child: const Text("Increment by 1",style:  TextStyle(fontSize: 20)))
        ],
      ),
    );
  }

}


/////////////////////////////////////////////////////////////////////
/*stateless widget*/
class HomePage extends StatelessWidget{
  final String msg;
  const HomePage({super.key, required this.msg});

  @override
  Widget build(BuildContext context){
    return Text(
      msg,
      style: const TextStyle(fontSize: 30),
    );
    /*
    return Scaffold(
      body: Center(
        child: Container(
          width: 200,
          height: 200,
          color: Colors.black12,
          child: Text("Stateless Widget"),
        ),
      ),
    );*/
  }
}

//////////////////////////////////////////////////////////////////////
/*Container widget*/
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Container(
        //heigth & width
        width: 300,
        height: 200,

        //color[can not provide color with decoration]
        // color: Color(0xFFCFCFCF),

        //margin all side
        margin: EdgeInsets.all(15),

        //padding
        padding: EdgeInsets.all(5),

        //aligment of child widget
        alignment: Alignment.centerRight,
        // alignment: Alignment.center,
        // alignment: Alignment.bottomCenter,
        // alignment: Alignment.topLeft,

        //decoration of container
        decoration: BoxDecoration(
          color: Color(0x48AFAEAE),
          //border color, width, etc
          border: Border.all(
            color: Colors.blueAccent,
            width: 2
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        // Rotation of the container
        transform: Matrix4.rotationZ(0.05),


        //child
        child: Text("Container With Text Child",
          style: TextStyle(
            color: Colors.blueAccent,
            fontSize: 22,
            fontWeight: FontWeight.bold,
        ),),
      ),


    );
  }
}

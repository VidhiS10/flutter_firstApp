import 'package:flutter/material.dart';

class scaffoldclass extends StatefulWidget{
  const scaffoldclass({super.key});

  @override
  State<scaffoldclass> createState() => _ScaffoldState();
}

class _ScaffoldState extends State<scaffoldclass>{

  int _index=0;
  @override
  Widget build(BuildContext context){

    return Scaffold(
     //1. appBar
     appBar: AppBar(
       title: Text(
           "Scaffold Example",
         style: TextStyle(
           color: Color(0xFF061E01),
           fontSize: 20,
           // fontWeight: FontWeight.bold,
           shadows: [
             Shadow(
               color: Color(0x751D2204),
               offset: Offset(1,1),
               blurRadius: 3,
             ),
           ],
         ),
       ),
       backgroundColor: Color(0x75859565),
     ),

     //2. body
     body: const Center(child: Text('Body Content',style: TextStyle(
         fontSize: 24
     ),)),

     //3. floatingActionButton
     floatingActionButton: FloatingActionButton(
       onPressed: (){
          print("clicked button!");
         },
       backgroundColor: Color(0x75859565),
       child: Icon(
         Icons.add,
         color: Color(0xFF061E01),
       ),
     ),

     //4. Drawer
     drawer: Drawer(
       child: Center(
         child: Text("Drawer in side bar",
           style: TextStyle(
             fontSize: 24
           ),
         ),
       ),
     ),


      //5.bottomNavigationBar

     bottomNavigationBar: BottomNavigationBar(
         items:[
           BottomNavigationBarItem(
               label: "HOME",
               icon: Icon(Icons.home)),
           BottomNavigationBarItem(
               label:"ACCOUNT",
               icon:Icon(Icons.account_box)),
           BottomNavigationBarItem(
               label: "SEARCH",
               icon: Icon(Icons.search))
         ],
       backgroundColor: Color(0x75859565) ,
       selectedItemColor: Colors.white,
         currentIndex: _index,
         onTap: (value) {
           setState(() {
             _index = value;
           });
           if (value == 0) {
             print("HOME clicked");
           } else if (value == 1) {
             print("ACCOUNT clicked");
           } else if (value == 2) {
             print("SEARCH clicked");
           }
           },
       // currentIndex: ,
       // onTap: (int indexofitem){print(indexofitem);},

     ),

      //6.end Drawer
      endDrawer: Drawer(
        child: Center(
          child: Text(" End Drawer in side bar",
            style: TextStyle(
                fontSize: 24
            ),
          ),
        ),
      ),





    );

    /*
    return Scaffold(

      appBar: AppBar(title: const Text('Scaffold Example')),
      body: const Center(child: Text('Body Content')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerFloat,
      drawer: const Drawer(child: Center(child: Text('Drawer'))),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      backgroundColor: Colors.white,
    );*/

  }
}
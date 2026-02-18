import 'package:flutter/material.dart';

class TabControllerScreen extends StatefulWidget{
  const TabControllerScreen({super.key});

  @override
  State<TabControllerScreen> createState()=> _StateTabController();
}

class _StateTabController extends State<TabControllerScreen>{
  @override
  Widget build(BuildContext build){
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Tab Controller"),
          backgroundColor: Color(0xFF002929),

          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            unselectedLabelColor: Colors.white,
            labelColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.cloud),),
              Tab(icon: Icon(Icons.sunny),),
              Tab(icon: Icon(Icons.beach_access )),
            ],
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            color: Color(0xFFE6FFFF)
          ),
          child: TabBarView(

            children: [
              Container(alignment: Alignment.center,child: Text("Cloudy Weather", style: TextStyle(color: Color(0xFF002929), fontSize: 22, fontWeight: FontWeight.bold),)),
              Container(alignment: Alignment.center,child: Text("Sunny Weather", style: TextStyle(color: Color(0xFF002929), fontSize: 22, fontWeight: FontWeight.bold),)),
              Container(alignment: Alignment.center,child: Text("Rainy Weather", style: TextStyle(color: Color(0xFF002929), fontSize: 22, fontWeight: FontWeight.bold),)),
            ],
          ),
        ),
      )
    );
  }
}
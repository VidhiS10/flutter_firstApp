import 'package:first_app/GetX/movie.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ObxStateManage extends StatefulWidget {
  const ObxStateManage({super.key});
  
  @override 
  State<ObxStateManage> createState() => _StateObx();
}

class _StateObx extends State<ObxStateManage>{
  
  var count = 0.obs;

  var movie= Movie();
  var movieObs= MovieObs(name: "Dhammal", ticket: 200).obs;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Obx State Manager"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Obx(()=> Text(
              "name: ${movie.name.value}\nticket: ${movie.ticket.value}",
              style: TextStyle(fontSize: 25),)),
            ElevatedButton(
              onPressed: (){
                movie.name.value="Zindagi na milegi dubara";
              },

                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white
              ),

              child: Text("Change movie name"),
            ),

            SizedBox(height: 20,),
            Obx(()=> Text(
              "name: ${movieObs.value.name}\nticket: ${movieObs.value.ticket}",
              style: TextStyle(fontSize: 25),)),
            ElevatedButton(
              onPressed: (){
                movieObs.value.ticket =500;
                movieObs.refresh();
              },
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white
              ),
              child: Text("Change ticket price"),

            ),

            SizedBox(height: 20,),
            Obx(()=> Text("Count: $count", style: TextStyle(fontSize: 30),)),
            IconButton(
              onPressed: (){
                count++;
              },
              icon: Icon(Icons.add, color: Colors.white, size: 50,),
              style: IconButton.styleFrom(
                backgroundColor: Colors.indigo,
              ),
            ),


          ],
        ),
      ),
    );
  }
}
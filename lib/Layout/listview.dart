import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Listview extends StatefulWidget{
  const Listview({super.key});

  @override
  State<Listview> createState()=> _StateListview();
}

class _StateListview extends State<Listview>{

  //list for ListView.builder
  var listNames=["Vidhi", "Dev", "Mohit", "Vishwa", "Aayushi", "Ayush", "Krishta", "Kavi", "Rahgav", "Rajvi"];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: customAppBar("ListView layout"),
      body: Container(
        margin: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(0.5),
              child: Text("Simple Listview", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500, color: Color(
                  0xFF020967)),),
            ),
            //simple listview
            SizedBox(
              height: 50,
              child:ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.all(5),
                physics: BouncingScrollPhysics(),
                reverse: true,
                children:[
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("1st Row", style: TextStyle(fontSize: 20, color: Colors.black),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("2nd Row", style: TextStyle(fontSize: 20,color: Colors.black),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("3rd Row", style: TextStyle(fontSize: 20, color: Colors.black),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("1st Row", style: TextStyle(fontSize: 20, color: Colors.black),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("2nd Row", style: TextStyle(fontSize: 20,color: Colors.black),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("3rd Row", style: TextStyle(fontSize: 20, color: Colors.black),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("1st Row", style: TextStyle(fontSize: 20, color: Colors.black),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("2nd Row", style: TextStyle(fontSize: 20,color: Colors.black),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("3rd Row", style: TextStyle(fontSize: 20, color: Colors.black),),
                  ),
                ],
              )
            ),
            Divider(),
            Padding(
              padding: EdgeInsets.all(0.5),
              child: Text("Simple Listview with list generator", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500, color: Color(
                  0xFF020967)),),
            ),
            SizedBox(
                height: 50,
                child:ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.all(5),
                  physics: BouncingScrollPhysics(),
                  children:List.generate(9, (index) {
                    return Container(
                      width: 120,
                      margin: EdgeInsets.all(8),
                      color: Colors.cyan.shade100,
                      alignment: Alignment.center,
                      child: Text(
                        'Item ${index + 1}',
                        style: TextStyle(fontSize: 18),
                      ),
                    );
                  }),
                )
            ),
            Divider(),
            Padding(
              padding: EdgeInsets.all(0.5),
              child: Text("ListView Builder with listtile", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500, color: Color(
                  0xFF020967)),),
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index){
                  return ListTile(
                    title: Text('$index'),
                    leading: Icon((Icons.person)),
                    subtitle: Text("item"),
                    trailing: Icon((Icons.arrow_forward_outlined)),
                    // enabled: false,
                    // selected: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 15),
                    onTap: (){
                      print("Clicked $index item");
                    },

                  );
                }
              ),
            ),
            Divider(),
            Padding(
              padding: EdgeInsets.all(0.5),
              child: Text("Listview builder with list", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500, color: Color(
                  0xFF020967)),),
            ),
            SizedBox(
                height: 50,
                child:ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: listNames.length ,
                  itemBuilder: (context, index){
                    return Container(
                      height: 50,
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "${index+1} ${listNames[index]}",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Color(0xff002735)
                        ),
                      ),
                    );
                  },
                )
            ),
            /*Divider(),
            Padding(
              padding: EdgeInsets.all(0.5),
              child: Text("Horizontal Listview separators with list ", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500, color: Color(
                  0xFF020967)),),
            ),
            SizedBox(
                height: 100,
                child:ListView.separated(
                  separatorBuilder: (context, index){
                    return Divider(
                      height: 5,
                      thickness: 1,
                      color: Colors.indigo,
                      indent: 5,
                      endIndent: 5,
                    );
                  },
                  scrollDirection: Axis.vertical,
                  itemCount: listNames.length ,
                  itemBuilder: (context, index){
                    return Container(
                      height: 50,
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "${index+1} ${listNames[index]}",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                            color: Color(0xff002735)
                        ),
                      ),
                    );
                  },
                )
            ),
            */

            Divider(),
            Padding(
              padding: EdgeInsets.all(0.5),
              child: Text("Vertical Listview separators with list ", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500, color: Color(
                  0xFF020967)),),
            ),
            SizedBox(
                height: 40,
                child:ListView.separated(
                  separatorBuilder: (context, index){
                    return VerticalDivider(
                      width: 50,
                      thickness: 1,
                      color: Colors.indigo,
                      indent: 5,
                      endIndent: 5,
                    );
                  },
                  scrollDirection: Axis.horizontal,
                  itemCount: listNames.length ,
                  itemBuilder: (context, index){
                    return Container(
                      height: 50,
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "${index+1} ${listNames[index]}",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 18,
                            color: Color(0xff002735)
                        ),
                      ),
                    );
                  },
                )
            ),

            Divider(),
            Padding(
              padding: EdgeInsets.all(0.5),
              child: Text("Custom Listview ", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500, color: Color(
                  0xFF020967)),),
            ),
            SizedBox(
                height: 30,
                child: ListView.custom(
                  scrollDirection: Axis.horizontal,
                  childrenDelegate: SliverChildBuilderDelegate(
                    childCount: 1000,
                      (context, index){
                        return Container(
                          width: 40,
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          alignment: Alignment.center,
                          color: Colors.cyan.shade300,
                          child: Text(
                            '$index',
                            style: TextStyle(fontSize: 16),
                          ),
                        );
                      }
                  )
                )
            ),



          ],
        ),
      ),
    );
  }
}
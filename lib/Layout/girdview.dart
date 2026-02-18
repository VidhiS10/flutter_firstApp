import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:first_app/ui_helper/util.dart';
import 'package:flutter/material.dart';

class GridviewScreen extends StatefulWidget{
  const GridviewScreen({super.key});

  @override
  State<GridviewScreen> createState()=> _StateGrid();
}

class _StateGrid extends State<GridviewScreen>{
  var arrColors=[

    Colors.deepOrange.shade100,
    Colors.black12,
    Colors.deepOrange.shade200,
    Colors.black26,
    Colors.deepOrange.shade300,
    Colors.black38,
    Colors.deepOrange.shade400,
    Colors.black45,
    Colors.deepOrange.shade500,
    Colors.black54,
    Colors.deepOrange.shade600,
    Colors.black87,
    Colors.deepOrange.shade700,
    Colors.white10,
    Colors.deepOrange,
    Colors.black,
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Gird View Example"),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
          children: [
            Padding(padding: EdgeInsets.all(8),
            child: Text("GridView Count", style: textStyle25Blue(),),
            ),
            Container(
              height: 200,
              child: GridView.count(
                    crossAxisCount: 3,
                    crossAxisSpacing: 11,
                    mainAxisSpacing: 11,
                    // scrollDirection: Axis.vertical, //by default vertical
                    children: [
                      Container(color: arrColors[0],),
                      Container(color: arrColors[1],),
                      Container(color: arrColors[2],),
                      Container(color: arrColors[3],),
                      Container(color: arrColors[4],),
                      Container(color: arrColors[5],),
                      Container(color: arrColors[6],),
                      Container(color: arrColors[7],),
                      Container(color: arrColors[8],),
                      Container(color: arrColors[9],),
                      Container(color: arrColors[10],),
                      Container(color: arrColors[11],),
                      Container(color: arrColors[12],),
                    ],
                  ),
            ),
            Padding(padding: EdgeInsets.all(8),
              child: Text("GridView Extend", style: textStyle25Blue(),),
            ),
            Container(
              height: 150,
              child: GridView.extent(
                maxCrossAxisExtent: 85,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
                scrollDirection: Axis.horizontal,
                children: [
                      Container(color: arrColors[0],child: Text("0"),), Container(color: arrColors[1],),
                      Container(color: arrColors[2],), Container(color: arrColors[3],),
                      Container(color: arrColors[4],), Container(color: arrColors[5],),
                      Container(color: arrColors[6],), Container(color: arrColors[7],),
                      Container(color: arrColors[8],), Container(color: arrColors[9],),
                      Container(color: arrColors[10],), Container(color: arrColors[11],),
                      Container(color: arrColors[12],), Container(color: arrColors[0],child: Text("0"),),
                      Container(color: arrColors[1],), Container(color: arrColors[2],),
                      Container(color: arrColors[3],), Container(color: arrColors[4],),
                      Container(color: arrColors[5],), Container(color: arrColors[6],),
                      Container(color: arrColors[7],), Container(color: arrColors[8],),
                      Container(color: arrColors[9],), Container(color: arrColors[10],),
                      Container(color: arrColors[11],), Container(color: arrColors[12],),
                      Container(color: arrColors[0],child: Text("0"),), Container(color: arrColors[1],),
                      Container(color: arrColors[2],), Container(color: arrColors[3],),
                      Container(color: arrColors[4],), Container(color: arrColors[5],),
                      Container(color: arrColors[6],), Container(color: arrColors[7],),
                      Container(color: arrColors[8],), Container(color: arrColors[9],),
                      Container(color: arrColors[10],), Container(color: arrColors[11],),
                      Container(color: arrColors[12],), Container(color: arrColors[0],child: Text("0"),),
                      Container(color: arrColors[1],), Container(color: arrColors[2],),
                      Container(color: arrColors[3],), Container(color: arrColors[4],),
                      Container(color: arrColors[5],), Container(color: arrColors[6],),
                      Container(color: arrColors[7],), Container(color: arrColors[8],),
                      Container(color: arrColors[9],), Container(color: arrColors[10],),
                      Container(color: arrColors[11],), Container(color: arrColors[12],),
                    ],
              ),
            ),
            Padding(padding: EdgeInsets.all(8),
              child: Text("GridView Builder", style: textStyle25Blue(),),
            ),
            Container(
              height: 70,
              child: GridView.builder(
                itemCount: arrColors.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:4,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5
                ),
                itemBuilder: (context, index){
                  return Container(
                    color: arrColors[index],
                  );
                },
              ),
            ),
            Padding(padding: EdgeInsets.all(8),
              child: Text("GridView custom", style: textStyle25Blue(),),
            ),
            Container(
              height: 200,
              child: GridView.custom(
                scrollDirection: Axis.horizontal,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:2,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 5
                ),
                childrenDelegate: SliverChildBuilderDelegate(
                      (context, index) {
                    return Container(
                      color: Colors.teal,
                      child: Text('Item $index'),
                    );
                  },
                  childCount: 20,
                ),
              ),
            )

          ],
            ),
        ),
      ),
    );
  }

}
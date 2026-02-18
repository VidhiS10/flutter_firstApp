import 'package:first_app/AllWidgets/ButtonTypes.dart';
import 'package:first_app/AllWidgets/assetimg.dart';
import 'package:first_app/AllWidgets/card.dart';
import 'package:first_app/AllWidgets/circleavatar_widget.dart';
import 'package:first_app/AllWidgets/gradientEg.dart';
import 'package:first_app/AllWidgets/inkwell_widget.dart';
import 'package:first_app/AllWidgets/layout_builder.dart';
import 'package:first_app/AllWidgets/rangeSlider.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

import '../widgets/rounded_btn.dart';
import 'dailogs.dart';
import 'datetime.dart';
import 'expansiontile.dart';

class NavigatorTypes extends StatefulWidget{
  const NavigatorTypes({super.key});
  @override
  State<NavigatorTypes> createState()=> _NavigatorState();

}

class _NavigatorState extends State<NavigatorTypes> {
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: customAppBar("Widgets"),
     body: Container(
         // scrollDirection: Axis.,
         child: Center(
           // padding: EdgeInsets.all(8),
           child: Column(
             mainAxisAlignment: MainAxisAlignment.spaceAround,
             children: [
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "Gradient",
                   callback: (){
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                        builder: (context)=> GradientExample())
                     );
                   },
                 ),
               ),SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "RangeSlider",
                   callback: (){
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                        builder: (context)=> RangesliderExample())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "Button Types",
                   callback: (){
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                        builder: (context)=> ButtonTypes())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "Card Widget",
                   callback: (){
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                        builder: (context)=> CardWidget())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "Assets Image",
                   callback: (){
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                        builder: (context)=> assetImg())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "Circle Avatar",
                   callback: (){
                     Navigator.push(
                         context,
                         MaterialPageRoute(
                             builder: (context)=> CircleavatarWidget())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "Dailog Boxs",
                   callback: (){
                     Navigator.push(
                         context,
                         MaterialPageRoute(
                             builder: (context)=> DailogsScreen())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "Date Time",
                   callback: (){
                     Navigator.push(
                         context,
                         MaterialPageRoute(
                             builder: (context)=> DateTimeScreen())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "ExpensionTile",
                   callback: (){
                     Navigator.push(
                         context,
                         MaterialPageRoute(
                             builder: (context)=> ExpansionTileScreen())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "InkWell Widget",
                   callback: (){
                     Navigator.push(
                         context,
                         MaterialPageRoute(
                             builder: (context)=> InkWell_widget())
                     );
                   },
                 ),
               ),
               SizedBox(
                 width: 350,
                 child: RoundedButtonBlue(
                   btnName: "Layout Builder",
                   callback: (){
                     Navigator.push(
                         context,
                         MaterialPageRoute(
                             builder: (context)=> LayoutBuilderExample())
                     );
                   },
                 ),
               ),
             ],
           ),
         ),
       ),

   );
  }
}
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

class BasicBuildTimeLine extends StatelessWidget {
  const BasicBuildTimeLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("TimeLine"),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            spacing: 0,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // Text("First complete"),
              buildTimeLineItem(
                title: "title",
                subTitle: "subTitle",
                isComplete: true,
                isFirst: true
              ),
              // Text("not complete"),
              buildTimeLineItem(
                title: "title",
                subTitle: "subTitle",
                isComplete: false,
              ),
              // Text("complete"),
              buildTimeLineItem(
                title: "title",
                subTitle: "subTitle",
                isComplete: false,
              ),
              // Text("last not complete"),
              buildTimeLineItem(
                title: "title",
                subTitle: "subTitle",
                isComplete: false,
                isLast: true
              ),
              const SizedBox(height: 100,),
          TimelineTile(
            isFirst: true,
            indicatorStyle: IndicatorStyle(
              width: 20,
              color: Colors.blue,
            ),

            beforeLineStyle: LineStyle(color: Colors.grey),
            endChild: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Order Placed"),
                  Text("07:28 PM, 03 July, 2023"),
                ],
              ),
            ),
          ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildTimeLineItem({
  required String title,
  required String subTitle,
  required bool isComplete,
  bool isFirst =false ,
  bool isLast = false
}) {
  return TimelineTile(
    isFirst: isFirst,
    isLast: isLast,
    indicatorStyle: IndicatorStyle(
      indicator:Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isComplete ?Colors.blue :Colors.white,
              border: Border.all(
                width: 2,
                color: isComplete ? Colors.blue:Colors.grey
              )
            ),
            child: isComplete ? Icon(Icons.check,size: 16, color: Colors.white,):null,
          ),
      width: 20,color: isComplete ?Colors.blue :Colors.transparent,
    ),
    beforeLineStyle: isComplete ? LineStyle(thickness: 2,color: Colors.blue):LineStyle(thickness: 2,color: Colors.grey),
    endChild: Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20,),
          Text(title),
          Text(subTitle),
        ],
      ),
    ),
  );
}



// child: Row(
//   crossAxisAlignment: CrossAxisAlignment.end,
//   children: [
//     SizedBox(
//       width: 60,
//       child: Column(
//         children: [
//           if(!isFirst)
//             Container(
//                 width: 2,
//                 height: 50,
//                 color: isComplete ? Colors.blue:Colors.grey
//             ),
//           Container(
//             width: 24,
//             height: 24,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: isComplete ?Colors.blue :Colors.transparent,
//               border: Border.all(
//                 width: 2,
//                 color: isComplete ? Colors.blue:Colors.grey
//               )
//             ),
//             child: isComplete ? Icon(Icons.check,size: 16, color: Colors.white,):null,
//           ),
//         ],
//       ),
//       ),
//
//     Expanded(
//       child: Container(
//         margin: EdgeInsets.only(left: 20, bottom: 16),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.end,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(title,style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: isComplete ? Colors.blue:Colors.black
//             ),),
//             // const SizedBox(height: 5,),
//             Text(subTitle,style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//               color: isComplete ? Colors.blue:Colors.black
//             ),),
//           ],
//         ),
//       )
//     ),
//   ],
//
// ),
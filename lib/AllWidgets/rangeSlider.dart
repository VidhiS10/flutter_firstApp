import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class RangesliderExample extends StatefulWidget{
  const RangesliderExample({super.key});
  
  @override 
  State<RangesliderExample> createState()=>_rangeSliderState();
}

class _rangeSliderState extends State<RangesliderExample>{
  RangeValues values=RangeValues(0, 1);

  @override
  Widget build(BuildContext context){
    RangeLabels labels= RangeLabels(values.start.toString(), values.end.toString());
    return Scaffold(
      appBar: customAppBar("Range Slider"),
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(15),
        color: Colors.black12,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Range Slider between 0 to 100 "),
            RangeSlider(
              values: values,
              divisions: 5,
              min: 0,
              max: 100,
              labels: labels,
              onChanged: (newValue){
                values=newValue;
                print("${newValue.start}, ${newValue.end}");
                setState(() {
                });
              }
            ),
          ],
        ),
      ),
    );
  }
}
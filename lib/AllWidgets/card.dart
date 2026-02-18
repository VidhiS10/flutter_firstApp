import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:first_app/ui_helper/util.dart';
import 'package:flutter/material.dart';

class CardWidget extends StatefulWidget{
  const CardWidget({super.key});

  @override
  State<CardWidget> createState()=> _StateCard();
}

class _StateCard extends State<CardWidget>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Card Widget"),
      body: Center(
          child: Card(
            elevation: 6,
            color: Colors.white,
            shadowColor: Colors.grey,
            margin: EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
              side: BorderSide(color: Colors.blue, width: 1),
            ),
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Custom Card',
                style: textStyle18(),
              ),
            ),
          )

      ),
    );
  }

}
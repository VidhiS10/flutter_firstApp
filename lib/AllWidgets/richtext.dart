import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class RichtextExample extends StatefulWidget{
  const RichtextExample({super.key});

  @override
  State<RichtextExample> createState() => _StateRichtext();
}

class _StateRichtext extends State<RichtextExample>{

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: customAppBar("RichText Widgets"),
      body: Center(
        child: RichText(
          textAlign: TextAlign.center,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          text: TextSpan(
              style: TextStyle(fontSize: 25, color: Colors.black),
              children: [
                TextSpan(text: 'Welcome to '),
                TextSpan(
                  text: 'Flutter',
                  style: TextStyle(
                    color: Colors.cyan,
                    fontWeight: FontWeight.bold
                  )
                ),
                TextSpan(
                  text: '\nDevelopment',
                  style: TextStyle(
                    color: Colors.cyan
                  )

                )

              ],
          )
        ),
      )

    );
  }
}
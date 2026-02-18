import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:first_app/widgets/rounded_btn.dart';
import 'package:flutter/material.dart';

import 'AllWidgets/card.dart';
import 'AllWidgets/progress_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Main screen"),
      body: Container(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 350,
                    child: RoundedButtonBlue(
                      btnName: "progress bar",
                      callback: (){
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context)=> ProgressBar())
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10,),
              
                  Container(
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
                  const SizedBox(height: 10,),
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
                  const SizedBox(height: 10,),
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
                  const SizedBox(height: 10,),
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
                  const SizedBox(height: 10,),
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
                  const SizedBox(height: 10,),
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
                  const SizedBox(height: 10,),
                ],
              ),
            ),
          ),
        ),

    );
  }
}

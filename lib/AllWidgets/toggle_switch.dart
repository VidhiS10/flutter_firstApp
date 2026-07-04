import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ToggleSwitch extends StatelessWidget {
  ToggleSwitch({super.key});

  var isToggle = false.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("toggle button"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Obx((){
              return  InkWell(
                onTap: (){
                  isToggle.value= !isToggle.value;
                },
                child: AnimatedContainer(
                  width: 50,
                  height: 25,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: isToggle.value ?Colors.blue:Colors.grey
                  ),
                  padding: EdgeInsets.all(3),
                  duration: Duration(milliseconds: 250),
                  child: AnimatedAlign(
                    alignment: isToggle.value ? Alignment.centerRight : Alignment.centerLeft,
                    duration: Duration(milliseconds: 250),
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white
                      ),
                    ),
                  ),
                ),
              );
            }),
            Obx((){
              return  InkWell(
                  onTap: (){
                    isToggle.value= !isToggle.value;
                  },
                  child: SizedBox(
                    width: 50,
                    height: 30,
                    child: Stack(
                      children: [
                        Center(
                          child: AnimatedContainer(
                            width: 40,
                            height: 18,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: isToggle.value ?Colors.blue:Colors.grey
                            ),
                            padding: EdgeInsets.all(3),
                            duration: Duration(milliseconds: 250),
                          ),
                        ),
                        Positioned(
                          child:  AnimatedAlign(
                            alignment: isToggle.value ? Alignment.centerRight : Alignment.centerLeft,
                            duration: Duration(milliseconds: 250),
                            child: Container(
                              width: 21,
                              height: 21,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xffEDEDED)
                              ),
                            ),
                          ),)
                      ],
                    ),
                  )
              );
            }),

          ],
        ),
      ),
    );
  }
}

import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class CircleavatarWidget extends StatefulWidget{
  const CircleavatarWidget({super.key});

  @override
  State<CircleavatarWidget> createState()=> _StateCircleAvatar();
}

class _StateCircleAvatar extends State<CircleavatarWidget>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Circle Avatar"),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.black12,
                child: Text("basic"),
                ),
              Divider(),
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/images/profile.png"),
              ),
              Divider(),
              CircleAvatar(
                radius: 30,
                child: Icon(Icons.people_alt_outlined),

              ),
              Divider(),
              CircleAvatar(
                // radius: 35,                      // main size
                minRadius: 20,                   // minimum size
                maxRadius: 40,                   // maximum size
                backgroundColor: Colors.blueGrey, // background color
                child: Text(
                  'A',                            // shown if image fails
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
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
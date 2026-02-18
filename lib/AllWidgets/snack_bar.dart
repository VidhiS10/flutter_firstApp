import 'package:first_app/AllWidgets/home_widget.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:first_app/widgets/rounded_btn.dart';
import 'package:flutter/material.dart';

class SnackBarExample extends StatelessWidget {
  const SnackBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("SnackBar Example"),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Center(
          child: Column(
            spacing: 30,
            children: [
              SizedBox(
                height: 60,
                width: 300,
                child: RoundedButton(
                  btnName: "Simple",
                  callback: (){
                    final snackBar = SnackBar(content: Text("Some Message"));
                    ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  },
                ),
              ),
              SizedBox(
                height: 60,
                width: 300,
                child: RoundedButton(
                  btnName: "Action",
                  callback: (){
                    final snackBar = SnackBar(
                      duration: Duration(seconds: 5),
                      content: Text("Infinity with action button"),
                        action: SnackBarAction(
                          label: "Dismiss",
                          onPressed: (){

                          },
                        ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(snackBar);
                  },
                ),
              ),
              SizedBox(
                height: 60,
                width: 300,
                child: RoundedButton(
                  btnName: "Remove",
                  callback: (){
                    final snackBar = SnackBar(
                      // duration: Duration(seconds: 10),
                      content: Text("Other messages removed. This is marked as an important message."),
                    );
                    ScaffoldMessenger.of(context)
                      ..removeCurrentSnackBar()
                      ..showSnackBar(snackBar);
                  },
                ),
              ),
              SizedBox(
                height: 60,
                width: 300,
                child: RoundedButton(
                  btnName: "Hide",
                  callback: (){
                    final snackBar = SnackBar(
                      // duration: Duration(seconds: 10),
                      content: Text("Other messages hidden. This is the important message"),
                    );
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(snackBar);
                  },
                ),
              ),
              SizedBox(
                height: 60,
                width: 300,
                child: RoundedButton(
                  btnName: "Show Then Navigate",
                  callback: () async{
                    final snackBar = SnackBar(
                      // duration: Duration(seconds: 10),
                      content: Text("Showing message first, then navigating to the Home page after 3 seconds."),
                    );
                    ScaffoldMessenger.of(context)
                      ..removeCurrentSnackBar()
                      ..showSnackBar(snackBar);

                    await Future.delayed(Duration(seconds: 3));

                    Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeWidget()));
                  },
                ),
              ),
              SizedBox(
                height: 60,
                width: 300,
                child: RoundedButton(
                  btnName: "Navigate Then Show",
                  callback: ()async{
                    final snackBar = SnackBar(
                      // duration: Duration(seconds: 10),
                      content: Text("Navigating to the Home page first, then showing the message."),
                    );

                    Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeWidget()));

                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(snackBar);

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

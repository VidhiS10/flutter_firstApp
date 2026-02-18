import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class DailogsScreen extends StatefulWidget{
  const DailogsScreen({super.key});

  @override
  State<DailogsScreen> createState()=> _StateDailogs();
}

class _StateDailogs extends State<DailogsScreen> {
  @override
  Widget build(BuildContext build) {
    return Scaffold(
      appBar: customAppBar("Dailogs example"),
      body: Container(
        padding: EdgeInsets.all(15),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("ALERT DIALOG BOX",  style: TextStyle(color: Color(0xFF002929), fontSize: 22, fontWeight: FontWeight.bold)),
            AlertDialog(
            // To display the title it is optional
              title: Text('Welcome'),
              // Message which will be pop up on the screen
              content: Text('GeeksforGeeks'),
              actions: [
                TextButton(
                  onPressed: () {
                    print("canceled");
                  },
                  child: Text('CANCEL'),
                ),
                TextButton(
                  onPressed: () {
                    print("Accepted");
                  },
                  child: Text('ACCEPT'),
                ),
              ],
            ),
            Text("SIMPLE DIALOG BOX",  style: TextStyle(color: Color(0xFF002929), fontSize: 22, fontWeight: FontWeight.bold)),
            SimpleDialog(
              title:const Text('GeeksforGeeks'),
              children: <Widget>[
                SimpleDialogOption(
                  onPressed: () { },
                  child:const Text('Option 1'),
                ),
                SimpleDialogOption(
                  onPressed: () { },
                  child: const Text('Option 2'),
                ),
              ],
            ),
            Text("SHOW DIALOG BOX",  style: TextStyle(color: Color(0xFF002929), fontSize: 22, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => SimpleDialog(
                    title: const Text('GeeksforGeeks'),
                    children: [
                      SimpleDialogOption(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Option 1'),
                      ),
                      SimpleDialogOption(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Option 2'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Show SimpleDialog"),
            ),

          ],
        ),
      ),
    );
  }
}
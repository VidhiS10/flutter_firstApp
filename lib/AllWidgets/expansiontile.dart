import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class ExpansionTileScreen extends StatefulWidget {
  const ExpansionTileScreen({super.key});

  @override
  State<ExpansionTileScreen> createState()=>_StateExpansiontileScreen();
}

class _StateExpansiontileScreen extends State<ExpansionTileScreen>{

  final ExpansibleController tile1 = ExpansibleController();
  final ExpansibleController tile2 = ExpansibleController();
  final ExpansibleController tile3 = ExpansibleController();


  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: customAppBar("Expansion Tile Example"),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: ListView(

          children: [
            SizedBox(height: 100,),
            ExpansionTile(
              controller: tile1,
              leading: Icon(Icons.person),
              // const CircleAvatar(
              //   backgroundImage: NetworkImage(
              //     "https://cdn-icons-png.flaticon.com/512/2922/2922561.png",
              //   ),
              // ),
              title: Text("Profile"),
              subtitle: Text("View details"),
              initiallyExpanded: false,
              childrenPadding: EdgeInsets.all(0.08),
              tilePadding: EdgeInsets.symmetric(horizontal: 16),
              backgroundColor: Colors.grey.shade200,
              collapsedBackgroundColor: Colors.white,
              textColor: Colors.deepOrange,
              collapsedTextColor: Colors.black,
              iconColor: Colors.deepOrange,
              collapsedIconColor: Colors.black,
              // controlAffinity: ListTileControlAffinity.leading,


              // trailing: Icon(Icons.arrow_drop_down),
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 15),
                  child: ListTile(
                    title: Text("UserName"),
                    subtitle: Text("user"),
                    leading: Icon(Icons.drive_file_rename_outline),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 15),
                  child: ListTile(
                    title: Text("EmailId"),
                    subtitle: Text("user@gmail.com"),
                    leading: Icon(Icons.email),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 15),
                  child: ListTile(
                    title: Text("Phone Number"),
                    subtitle: Text("7041016562"),
                    leading: Icon(Icons.phone),
                  ),
                )

              ],
            ),
            SizedBox(height: 100,),
            ExpansionTile(
              controller: tile2,
              leading: Icon(Icons.person),
              // const CircleAvatar(
              //   backgroundImage: NetworkImage(
              //     "https://cdn-icons-png.flaticon.com/512/2922/2922561.png",
              //   ),
              // ),
              title: Text("Images"),
              subtitle: Text("tap to see [initiallyExpanded: true]"),
              initiallyExpanded: true,
              childrenPadding: EdgeInsets.all(0.08),
              tilePadding: EdgeInsets.symmetric(horizontal: 16),
              backgroundColor: Colors.grey.shade200,
              collapsedBackgroundColor: Colors.white,
              textColor: Colors.deepOrange,
              collapsedTextColor: Colors.black,
              iconColor: Colors.deepOrange,
              collapsedIconColor: Colors.black,
              // controlAffinity: ListTileControlAffinity.leading,
              // trailing: Icon(Icons.arrow_drop_down),
              children: [
                Padding(
                  padding: EdgeInsets.all(0.08),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        child: Image.asset("assets/images/krishna.png",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,),
                      ),
                      Container(
                        child: Image.asset("assets/images/radha.png",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,),
                      ),
                      Container(
                        child: Image.asset("assets/images/krishna.png",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,),
                      ),
                      Container(
                        child: Image.asset("assets/images/radha.png",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,),
                      )
                      
                    ],
                  ),
                )

              ],
            ),

          ],
        )

      ),
    );
  }
}
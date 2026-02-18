import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class ButtonTypes extends StatefulWidget{
  const ButtonTypes({super.key});

  @override
  State<ButtonTypes> createState()=> _StateButton();

}

class _StateButton extends State<ButtonTypes>{

  String itemSelected="Unselect";

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: customAppBar("Button Widgets"),
      body: Container(
        margin: EdgeInsets.all(5),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              //1.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Elevated Button"),
                  ElevatedButton(
                    onPressed: (){
                      print("Elevated button clicked!");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:Color(0xFF053C03),
                      foregroundColor: Color(0xFFE5FAE5),
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      elevation: 10, //Shadow height
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                      )
                    ),
                    focusNode: FocusNode(), //Controls keyboard focus.
                    // autofocus: true, //Automatically focuses the button when screen loads.
                    clipBehavior: Clip.antiAlias,//Defines how content is clipped.

                    child: Text("Elevated!", style: TextStyle(fontSize: 24,
                    )),
                    onLongPress: (){print("Long pressed on elevated button");},
                  ),
                ],
              ),

              //2.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Text Button"),
                  TextButton(
                      onPressed: (){
                        print("Text Button Clicked!");
                      },  child: Text("Text!", style: TextStyle(fontSize: 24, color: Color(
                      0xFF053C03)
                      )),
                  ),
                ],
              ),

              //3.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Outlined Button"),
                  OutlinedButton(
                      onPressed:  (){
                        print("Outlined Button Clicked!");},
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Color(0xFF053C03))
                      ),
                      child: Text('outlined',style: TextStyle(fontSize: 24, color: Color(0xFF053C03))),
                  ),
                ],
              ),

              //4.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Icon Button"),
                  IconButton(
                    onPressed:  (){
                      print("icon Button Clicked!");},
                    icon: Icon(Icons.favorite),
                    color: Color(0xFF053C03),
                    iconSize: 30,
                    tooltip: 'Like',
                  ),
                ],
              ),

              //5.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Toggle Button"),
                  ToggleButtons(
                    isSelected: [true, false],
                    onPressed: (index) {},
                    children: const [
                      Icon(Icons.format_bold),
                      Icon(Icons.format_italic),
                    ],
                  ),
                ],
              ),
              //6.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Dropdown Button"),
                  DropdownButton<String>(
                    value: itemSelected,
                      items: [
                        DropdownMenuItem(child: Text("Please select"), value: 'Unselect',),
                        DropdownMenuItem(child: Text("1"), value: 'one',),
                        DropdownMenuItem(child: Text("2"), value: 'two',),
                      ],
                      onChanged: (selected)=>setState(() {
                        itemSelected=selected!;
                        print(itemSelected);
                      })
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Pop up Menu Button"),
                  PopupMenuButton<String>(
                    onSelected: (value) {},
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'edit', child: Text('Edit')),
                      PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                      tooltip:'PopupMenu',
                  ),

                ],
              )


            ],
          ),
        )
      ),
    );
  }
}
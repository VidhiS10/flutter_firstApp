import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

import '../ui_helper/util.dart' show textStyle18;

class TextFeildScreen extends StatefulWidget{
  const TextFeildScreen({super.key});

  @override
  State<TextFeildScreen> createState() => _StateTextField();

}

class _StateTextField extends State<TextFeildScreen>{

  final TextEditingController _userController =TextEditingController();
  final TextEditingController _pwdController =TextEditingController();
  final TextEditingController _phnController =TextEditingController();
  final TextEditingController _emailController =TextEditingController();
  final TextEditingController _DateTimeController =TextEditingController();
  final TextEditingController _Controller =TextEditingController();

  @override
  void dispose(){
    super.dispose();
    _Controller.dispose();
    _userController.dispose();
    _pwdController.dispose();
    _emailController.dispose();
    _DateTimeController.dispose();
    _phnController.dispose();

  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: customAppBar("TextField Example"),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            padding: EdgeInsets.all(15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 25,
                ),
                Text("Different TextField shows the keyborad type!", style: TextStyle(fontSize: 28),),
                const SizedBox(height: 30,),
                TextField(
                  controller: _Controller,
                  keyboardType: TextInputType.number,
                  // obscureText: true, //true means hide the text
                  maxLength: 5, //length of character
                  // maxLines: 2, //line of text
                  // enabled: false, //enable the text field
                  // readOnly:  true,
          
                  autofocus: true, //focus on the field while run the screen
                  cursorColor: Color(0xff630101),
                  style: TextStyle(fontSize: 21,
                      // backgroundColor: Color(0xffc15050)
                  ),
                  onChanged: (value){
                    print(value);
                  },
                  onSubmitted: (item){
                    print("item: $item");
                  },
                  decoration:InputDecoration(
                    hintText: "Hint text",
                    hintStyle: TextStyle(
                      color: Colors.black12
                    ),
                    labelText: "Label text",
                    labelStyle: TextStyle(
                      color: Colors.black
                    ),
                    helperText: "helper text ",
                    helperStyle: TextStyle(
                      color: Colors.red
                    ),
                    prefixIcon: Icon(Icons.person),
                    // prefixText: "Left text",
                    prefixIconColor: Colors.blueAccent,
                    suffixIcon: Icon(Icons.keyboard_arrow_right),
                    suffixIconColor: Colors.blueAccent,
          
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(
                        color: Colors.blueAccent,
                        width: 2,
                      ),
                      gapPadding: 10 //apply on helper text
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide(
                        color: Color(0xff002360),
                        width: 1.5
                      ),
                    ),
                    contentPadding: EdgeInsets.all(2)
                  ),
                ),
                Container(
                  height: 25,
                ),
                TextField(
                  keyboardType: TextInputType.text,
                  controller: _userController,
                  decoration: InputDecoration(
                    hintText: "username",
                    labelText: "user",
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xff002360),
                        width: 1.5
                      )
                    ),
                    focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                    )
                    // helperText: "Enter your name",
                  ),
                ),
                Container(
                  height: 25,
                ),
                TextField(
                  controller: _pwdController,
                  obscureText: true,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                      hintText: "Enter password",
                      labelText: "password",
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                      )
                    // helperText: "Enter your name",
                  ),
                ),
                Container(
                  height: 25,
                ),
                TextField(
                  controller: _phnController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      hintText: "enter mobile number",
                      labelText: "Mobile number",
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                      )
                    // helperText: "Enter your name",
                  ),
                ),
                Container(
                  height: 25,
                ),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                      hintText: "enter email",
                      labelText: "EmailID",
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                      )
                    // helperText: "Enter your name",
                  ),
                ),
                Container(
                  height: 25,
                ),
                TextField(
                  controller: _DateTimeController,
                  keyboardType: TextInputType.datetime,
                  decoration: InputDecoration(
                      hintText: "enter Date ",
                      labelText: "Date",
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Color(0xff002360),
                              width: 1.5
                          )
                      )
                    // helperText: "Enter your name",
                  ),
                ),
                Container(
                  height: 15,
                ),
                SizedBox(
                  width: 400,
                  child: ElevatedButton(
                    onPressed: (){
                      print("Entered Details\nlabel: ${_Controller.text}, user: ${_userController.text}, pwd: ${_pwdController.text}, mobile: ${_phnController.text}, email: ${_emailController.text}");
                    },
                    child: Text("Submit",
                      style: textStyle18()
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      foregroundColor: Colors.white,
                      elevation: 5,
                      padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),



              ],
            ),
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget{
  final String? btnName;
  final Icon? icon;
  final Color? bgColor;
  final TextStyle? txtStyle;
  final VoidCallback? callback;

  const RoundedButton({
    required this.btnName,
    this.icon,
    this.bgColor = Colors.blueAccent,
    this.txtStyle,
    this.callback,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (){
        callback!();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: Colors.white,
        shadowColor: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        )
      ),
      child: icon!=null ?
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon!,
              Container(width: 10,),
              Text(btnName!, style: txtStyle,)
            ],
          )
          : Text(btnName!, style: txtStyle,) ,
    );
  }

}

class RoundedButtonBlue extends StatelessWidget{
  final String? btnName;
  final Icon? icon;
  final Color? bgColor;
  final TextStyle? txtStyle;
  final VoidCallback? callback;

  const RoundedButtonBlue({
    required this.btnName,
    this.icon,
    this.bgColor = const Color(0xff000f47),
    this.txtStyle,
    this.callback,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (){
        callback!();
      },
      style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: Colors.white,
          shadowColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          )
      ),
      child: txtStyle!=null ?
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: 10,),
          Text(btnName!, style: txtStyle,)
        ],
      )
      : Text(
        btnName!,
        style: TextStyle(
          fontSize: 30,
          color: Colors.white,
        ),
      ) ,
    );
  }

}

class CommonBtn extends StatelessWidget {
  const CommonBtn({super.key, this.btnName, this.callback});
  
  final String? btnName;
  final VoidCallback? callback;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: 400,
      child: TextButton(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20)
          ),
          backgroundColor: Colors.grey.shade300,
          foregroundColor:Colors.deepOrange,
          textStyle: TextStyle(
            fontSize: 24,
          )
        ),
        onPressed: callback!, 
        child: Text(
          btnName!,

        )
      ),
    );
  }
}

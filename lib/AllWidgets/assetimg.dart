
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';


class assetImg extends StatefulWidget{
  const assetImg({super.key});

  @override
  State<assetImg> createState()=> _AssetImg();
}

class _AssetImg extends State<assetImg>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: customAppBar("Asset Image"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(
              'assets/images/image.jpg',
              width: 300,
              height: 600,
              fit: BoxFit.fill,
              alignment: Alignment.bottomCenter,
              // color: Colors.blue.withOpacity(0.5),
              // colorBlendMode: BlendMode.color,
            ),
            Text("Image of jpg format",style: TextStyle(fontSize: 20),)
          ],
        ),
      ),
    );
  }
}
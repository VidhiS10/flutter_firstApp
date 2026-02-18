import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class HeroAnimation extends StatefulWidget {
  const HeroAnimation({super.key});

  @override
  State<HeroAnimation> createState() => _HeroAnimationState();
}

class _HeroAnimationState extends State<HeroAnimation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Hero Animation page1"),
      body: Center(
        child:InkWell(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> HeroAnimation1()));
          },
          child: Hero(
            tag: "page", 
            child: Image.asset("assets/images/radha.png", width: 200,)
          ),
        ),
      ),
    );
  }
}

class HeroAnimation1 extends StatefulWidget {
  const HeroAnimation1({super.key});

  @override
  State<HeroAnimation1> createState() => _HeroAnimation1State();
}

class _HeroAnimation1State extends State<HeroAnimation1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Hero Animation page2"),
      body: Container(
        child: Hero(
          tag: "page",
          child: Image.asset("assets/images/radha.png",)
        ),
      ),
    );
  }
}

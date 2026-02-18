import 'package:first_app/AllWidgets/page_view.dart';
import 'package:first_app/AllWidgets/progress_bar.dart';
import 'package:first_app/AllWidgets/rangeSlider.dart';
import 'package:first_app/AllWidgets/richtext.dart';
import 'package:first_app/AllWidgets/snack_bar.dart';
import 'package:first_app/AllWidgets/tabcontroller.dart';
import 'package:first_app/AllWidgets/texfieldscreen.dart';
import 'package:first_app/AllWidgets/wrap.dart';
import 'package:first_app/Layout/row_widget.dart';
import 'package:first_app/Layout/scrollview_example.dart';
import 'package:first_app/Layout/stacklayout.dart';
import 'package:first_app/animation/cross_fade.dart';
import 'package:first_app/animation/foo_animation.dart';
import 'package:first_app/animation/hero_animation.dart';
import 'package:first_app/animation/list_wheel_scrollview.dart';
import 'package:first_app/animation/ripple_effect_animation.dart';
import 'package:first_app/animation/tween_animation.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:first_app/widgets/rounded_btn.dart';
import 'package:flutter/material.dart';

import '../Screen/implicit_animation.dart';
import 'animated_opacity.dart';
import 'explicit_animation.dart';



class HomeAnimation extends StatelessWidget {
  const HomeAnimation({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Layout > Home"),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: SingleChildScrollView(
              child: Column(
                spacing: 20,
                children: [
                  CommonBtn(
                    btnName: "Foo Animation",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FooAnimation()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Animated Opacity",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => AnimatedOpacityDemo()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Cross Fade Animation",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => CrossFade()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Hero Animation",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => HeroAnimation()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "List Wheel Scrollview",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ListWheelScrollviewDemo()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Tween Animation",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TweenAnimation()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Ripple Effect Animation",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => RippleEffectAnimation()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Implicit Animation",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ImplicitAnimationExample()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Explicit Animation",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ExplicitAnimationExample()
                          )
                      );
                    },
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

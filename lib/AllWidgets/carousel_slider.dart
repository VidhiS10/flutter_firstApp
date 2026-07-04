import 'package:carousel_slider/carousel_slider.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CarouselSliderExample extends StatefulWidget {
  const CarouselSliderExample({super.key});

  @override
  State<CarouselSliderExample> createState() => _CarouselSliderExampleState();
}

class _CarouselSliderExampleState extends State<CarouselSliderExample> {

  final items=[
    Image.asset('assets/images/krishna.png',height: 100,width: 300, fit:BoxFit.cover,),
    Image.asset('assets/images/radha.png',height: 100,width: 300, fit:BoxFit.cover,),
    Image.asset('assets/images/texture.jpg',height: 100,width: 300, fit:BoxFit.cover,),
    Image.asset('assets/images/image.jpg',height: 100,width: 300, fit:BoxFit.cover,),
  ];

  int myCurrentIndex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Image Slider"),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Auto Image Slider",style: TextStyle(fontSize: 22),),
            CarouselSlider(
              items: items,
              options: CarouselOptions(
                autoPlay: true,
                autoPlayCurve: Curves.fastOutSlowIn,
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                autoPlayInterval: const Duration(seconds: 3),

                enlargeCenterPage: true,
                aspectRatio: 2.0,

                height: 200,

                onPageChanged: (index,reason){
                  setState(() {
                    myCurrentIndex=index;
                  });
                }
              )
            ),
            const SizedBox(height: 10,),
            Text('WormEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
              effect: WormEffect(
                dotHeight: 5,
                dotWidth: 5,
                spacing: 5,
                dotColor: Colors.grey,
                activeDotColor: Colors.green,
                paintStyle: PaintingStyle.stroke,
              ),
            ),
            const SizedBox(height: 10,),
            Text('ExpandingDotsEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
              effect: ExpandingDotsEffect(
                dotHeight: 6,
                dotWidth: 6,
                expansionFactor: 3,
                spacing: 5,
                dotColor: Color(0xffE3E3E3),
                activeDotColor: Color(0xff637BDD)
              )
            ),
            const SizedBox(height: 10,),
            Text('ScrollingDotsEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
                effect: ScrollingDotsEffect(
                  dotHeight: 6,
                  dotWidth: 6,
                  spacing: 8,
                )
            ),
            const SizedBox(height: 10,),
            Text('JumpingDotEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
                effect: JumpingDotEffect(
                  dotHeight: 6,
                  dotWidth: 6,
                  jumpScale: .7,
                )
            ),
            const SizedBox(height: 10,),
            Text('SlideEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
                effect: SlideEffect(
                  dotHeight: 6,
                  dotWidth: 6,
                  spacing: 6,
                )
            ),
            const SizedBox(height: 10,),
            Text('SwapEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
                effect: SwapEffect(
                  dotHeight: 6,
                  dotWidth: 6,
                )
            ),
            const SizedBox(height: 10,),
            Text('ScaleEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
                effect: ScaleEffect(
                  dotHeight: 6,
                  dotWidth: 6,
                  scale: 2,
                )
            ),
            const SizedBox(height: 10,),
            Text('ColorTransitionEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
                effect: ColorTransitionEffect(
                  dotHeight: 6,
                  dotWidth: 6,
                )
            ),
            const SizedBox(height: 10,),
            Text('CustomizableEffect'),
            AnimatedSmoothIndicator(
              activeIndex: myCurrentIndex,
              count: items.length,
              effect: CustomizableEffect(
                dotDecoration: DotDecoration(
                  width: 8,
                  color: Colors.blue,
                  height: 8,
                ),
                activeDotDecoration: DotDecoration(
                  width: 12,
                  height: 12,
                  color: Colors.red
                ),
            )
            ),
          ],
        ),
      ),
    );
  }
}

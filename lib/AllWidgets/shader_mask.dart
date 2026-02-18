
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../scaffoldClass/appbarCustom.dart';

class ShaderMaskEx extends StatelessWidget {
  const ShaderMaskEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: customAppBar("ShaderMask"),

        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 20,
              children: [
                Container(
                    color: Colors.grey.shade400,
                    child: ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [Colors.orange, Colors.red],
                      ).createShader(bounds),
                      child: Text(
                        "Gradient Text",
                        style: TextStyle(
                          color: Colors.white, // important!
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                ),
                LinearGradientWeight(),
                RadialGradientWeight(),
                SizePosition(),
                SweepGradientWeight(),
                Text("data"),
                ImageShaderWidget(),
              ],
            ),
          ),
        )
    );
  }
}

class LinearGradientWeight extends StatelessWidget {
  const LinearGradientWeight({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ShaderMask(
        blendMode: BlendMode.color,
        shaderCallback: (rect)=>LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.red,
            Colors.blue,
            Colors.green
          ]
        ).createShader(rect),
        child: Container(
          // height: screenHeight *0.40 ,
          child: Image.asset(
            'assets/images/krishna.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class SizePosition extends StatelessWidget {
  const SizePosition({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      child: ShaderMask(
        blendMode: BlendMode.color,
        shaderCallback: (rect)=>RadialGradient(

          colors: [
            Colors.indigo,
            Colors.black
          ]
        ).createShader(rect.translate(5, 90)),
        child: Container(
          // height: screenHeight *0.40 ,
          child: Image.asset(
            'assets/images/krishna.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class RadialGradientWeight extends StatelessWidget {
  const RadialGradientWeight({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ShaderMask(
        blendMode: BlendMode.color,
        shaderCallback: (rect)=>RadialGradient(
          radius: 0.8,
          colors: [
            Colors.orange,
            Colors.yellow,
          ]
        ).createShader(rect),
        child: Container(
          // height: screenHeight *0.40 ,
          child: Image.asset(
            'assets/images/krishna.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class SweepGradientWeight extends StatelessWidget {
  const SweepGradientWeight({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ShaderMask(
        // blendMode: BlendMode.color,
        shaderCallback: (rect)=>SweepGradient(
          startAngle: 0,
          endAngle: math.pi,
          colors: [
            Colors.indigo,
            Colors.deepOrange,
          ],
          transform: GradientRotation(math.pi/4)
        ).createShader(rect),
        child: Container(
          // height: screenHeight *0.40 ,
          child: Image.asset(
            'assets/images/krishna.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class ImageShaderWidget extends StatelessWidget {
  const ImageShaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: FutureBuilder<ui.Image>(
        future: loadImage(),
        builder: (context, snapshot){
          if(!snapshot.hasData){
            return Center(child: CircularProgressIndicator(),);
          }else{
            final img=snapshot.data!;
            return ShaderMask(
              shaderCallback: (rect) => ImageShader(
                img,
                TileMode.mirror,
                TileMode.mirror,
                Matrix4.identity().storage,
              ),
              child: Image.asset(
                'assets/images/krishna.png',
                fit: BoxFit.cover,
              ),
            );
          }

        }),
    );
  }

  Future<ui.Image> loadImage() async{
    final imageBytes=await rootBundle.load('assets/images/texture.jpg');
    return decodeImageFromList(imageBytes.buffer.asUint8List());
  }
}




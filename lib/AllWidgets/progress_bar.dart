import 'package:first_app/AllWidgets/shader_mask.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Progress Bar Example"),
      body: SafeArea(
        child:  Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 50,
                  width: 300,
                  child: ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> circular()));
                  }, child: Text("Circular")),
                ), Container(
                  height: 50,
                  width: 300,
                  child: ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> Linear()));
                  }, child: Text("Linear")),
                ),
                Container(
                  height: 50,
                  width: 300,
                  child: ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> ShaderMaskEx()));
                  }, child: Text("Shader Mask")),
                ),

              ],
            ),
        ),
        ),

    );
  }
}

class circular extends StatelessWidget {
  const circular({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Circular Progress Bar"),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomProgress(
                label: "Simple Circular Progess Bar",
                progressBar: CircularProgressIndicator(),
              ),
              CustomProgress(
                label: "Simple Circular Progess Bar \nRuns only once 0-80%",
                progressBar:TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 0.80), //end define here the value
                  duration: Duration(seconds: 10),
                  builder: (context, value, _) {
                    return CircularProgressIndicator(
                      value: value,
                      strokeWidth: 6,
                    );
                  },
                ),
              ),
              CustomProgress(
                label: "Circular Progess Bar with parameters",
                progressBar:CircularProgressIndicator(
                  strokeWidth: 8,
                  backgroundColor: Colors.red,
                  color: Colors.indigo,
                  strokeAlign: 2, //size
                  // padding: EdgeInsets.all(5),
                  // value: 0.1,
                ),
              ),
              CustomProgress(
                label: "Custom",
                progressBar: CustomCircularProgress(
                  progress: 0.75,
                  size: 100,
                  strokeWidth: 10,
                  backgroundColor: Colors.grey.shade300,
                  progressColor: Colors.green,
                ),
              ),

            ],
          ),
        ),
      )
    );
  }
}


class Linear extends StatelessWidget {
  const Linear({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Linear Progress Bar"),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 30,
            children: [
              CustomProgress(
                label: "Linear Progress Bar",
                progressBar: LinearProgressIndicator(),
              )
            ],
          ),
        ),
      )
    );
  }
}

class CustomProgress extends StatelessWidget {
  const CustomProgress({super.key, required this.label, this.progressBar});
  final String? label;
  final Widget? progressBar;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      height: 250,
      color: Colors.grey.shade300,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(label!),
          ),
          Container(child: progressBar!),
        ],

      ),
    );
  }
}


class CustomCircularProgress extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final double size;
  final double strokeWidth;
  final Color backgroundColor;
  final Color progressColor;
  final bool showText;
  final TextStyle? textStyle;

  const CustomCircularProgress({
    Key? key,
    required this.progress,
    this.size = 80,
    this.strokeWidth = 8,
    this.backgroundColor = Colors.grey,
    this.progressColor = Colors.blue,
    this.showText = true,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: progress,
            strokeWidth: strokeWidth,
            backgroundColor: backgroundColor,
            color: progressColor,
          ),
          if (showText)
            Text(
              "${(progress * 100).toInt()}%",
              style: textStyle ??
                  TextStyle(
                    fontSize: size * 0.2,
                    fontWeight: FontWeight.bold,
                  ),
            ),
        ],
      ),
    );
  }
}


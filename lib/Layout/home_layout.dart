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
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:first_app/widgets/rounded_btn.dart';
import 'package:flutter/material.dart';

import 'column_widget.dart';
import 'girdview.dart';
import 'listview.dart';


class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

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
                    btnName: "Column Layout",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => column_widget()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "GridView Layout",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => GridviewScreen()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Listview layout",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Listview()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Row layout",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => row_widget()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Scrollview Layout",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ScrollviewExample()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Stack layout",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Stacklayout()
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

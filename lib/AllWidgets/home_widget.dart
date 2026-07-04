import 'package:first_app/AllWidgets/TimeLine/basic_build_time_line.dart';
import 'package:first_app/AllWidgets/carousel_slider.dart';
import 'package:first_app/AllWidgets/page_view.dart';
import 'package:first_app/AllWidgets/progress_bar.dart';
import 'package:first_app/AllWidgets/rangeSlider.dart';
import 'package:first_app/AllWidgets/richtext.dart';
import 'package:first_app/AllWidgets/snack_bar.dart';
import 'package:first_app/AllWidgets/tabcontroller.dart';
import 'package:first_app/AllWidgets/texfieldscreen.dart';
import 'package:first_app/AllWidgets/toggle_switch.dart';
import 'package:first_app/AllWidgets/upload_file.dart';
import 'package:first_app/AllWidgets/wrap.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:first_app/widgets/rounded_btn.dart';
import 'package:flutter/material.dart';

import 'ButtonTypes.dart';
import 'assetimg.dart';
import 'card.dart';
import 'circleavatar_widget.dart';
import 'dailogs.dart';
import 'datetime.dart';
import 'expansiontile.dart';
import 'gradientEg.dart';
import 'inkwell_widget.dart';
import 'layout_builder.dart';
import 'media_query.dart';

class HomeWidget extends StatelessWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("Widget > Home"),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: SingleChildScrollView(
              child: Column(
                spacing: 20,
                children: [
                  CommonBtn(
                    btnName: "CarouselSlider",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => CarouselSliderExample()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Toggle Switch",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ToggleSwitch()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Upload File",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => UploadFile()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Order Status",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => BasicBuildTimeLine()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Asset Image",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => assetImg()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Button types",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ButtonTypes()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Card types",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CardWidget()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Circle avatar",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CircleavatarWidget()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Dailog Boxs",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DailogsScreen()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "DateTime Screen",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DateTimeScreen()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "ExpansionTile ",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ExpansionTileScreen()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Gradient types",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GradientExample()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "InkWell",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => InkWell_widget()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "LayoutBuilder",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LayoutBuilderExample()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "MediaQuery",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MediaQueryExample()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "ProgressBar",
                    callback: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProgressBar()
                        )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Range Slider",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => RangesliderExample()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Richtext",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => RichtextExample()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "TabController Screen",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TabControllerScreen()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "TextFeild",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TextFeildScreen()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "Wrap ",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => WrapScreen()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "SnackBar ",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SnackBarExample()
                          )
                      );
                    },
                  ),
                  CommonBtn(
                    btnName: "PageView",
                    callback: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PageViewExample()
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

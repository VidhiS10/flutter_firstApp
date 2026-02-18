import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';

class LayoutBuilderExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:customAppBar("LayoutBuilder [RoutedScreen]"),
      body: LayoutBuilder(
        builder: (context, constraints) {

          // Parent width
          double width = constraints.maxWidth;

          if (width < 600) {
            return _mobileLayout();
          } else if (width < 1000) {
            return _tabletLayout();
          } else {
            return _desktopLayout();
          }
        },
      ),
    );
  }

  //mobile UI
  Widget _mobileLayout() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Card(
          margin: EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text('Item $index'),
          ),
        );
      },
    );
  }

  // tablet UI
  Widget _tabletLayout() {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      itemCount: 10,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 3,
      ),
      itemBuilder: (context, index) {
        return Card(
          child: Center(
            child: Text('Item $index'),
          ),
        );
      },
    );
  }

  //Desktop UI
  Widget _desktopLayout() {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      itemCount: 10,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        return Card(
          child: Center(
            child: Text('Item $index'),
          ),
        );
      },
    );
  }
}

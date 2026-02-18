import 'package:flutter/material.dart';
import 'package:get/get.dart';


/* ---------------- TRANSLATIONS ---------------- */
class MyTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'title': 'GetX Internationalization',
      'hello': 'Hello',
      'change': 'Change Language',
      'english': 'English'
    },
    'hi_IN': {
      'title': 'गेटएक्स अंतरराष्ट्रीयकरण',
      'hello': 'नमस्ते',
      'change': 'भाषा बदलें',
      'english': 'अंग्रेज़ी'
    },

  };
}


class MyAppInternationalisation extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: MyTranslations(),
      locale: Locale('en', 'US'),
      fallbackLocale: Locale('en', 'US'),
      home: HomePageI(),
    );
  }
}


class HomePageI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('title'.tr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'hello'.tr,
              style: TextStyle(fontSize: 30),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.updateLocale(Locale('hi', 'IN'));
              },
              child: Text('change'.tr),
            ),
            ElevatedButton(
              onPressed: () {
                Get.updateLocale(Locale('en', 'US'));
              },
              child: Text("english".tr),
            ),
          ],
        ),
      ),
    );
  }
}

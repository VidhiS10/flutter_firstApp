// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
//
// class StorageServices extends GetxService{
//   static StorageServices get to => Get.find();
//   late GetStorage _box;
//
//   @override
//   void onInit() async{
//     super.onInit();
//     await GetStorage.init();
//     _box=GetStorage();
//   }
//
//   //token management
//   String? getToken()=> _box.read('token'); //retrieve data
//   void setToken(String token)=> _box.write('token', token); //store data
//   void removeToken() => _box.remove('token'); //delete a specific key
//
//   //language management
//   String? getLanguage() => _box.read('language');
//   void setLanguage(String language) => _box.write('language', language);
//
//   //theme management
//   bool isDarkMode() => _box.read('darkMode') ?? false;
//   void setDarkMode(String value) => _box.write('darkMode', value);
//
//   //generic storage methods
//   T? read<T>(String key) => _box.read(key);
//   void write<T>(String key, T value) => _box.write(key, value);
//   void remove(String key) =>_box.remove(key);
//   void clear()=> _box.erase(); //clearing all stored data from GetStorage
// }

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageServices extends GetxService {
  static StorageServices get to => Get.find();

  final GetStorage _box = GetStorage(); // ✅ initialize directly

  String? getToken() => _box.read('token');
  void setToken(String token) => _box.write('token', token);
  void removeToken() => _box.remove('token');


  String? getLanguage() => _box.read('language');
  void setLanguage(String language) => _box.write('language', language);

  bool isDarkMode() => _box.read('darkMode') ?? false;
  void setDarkMode(bool value) => _box.write('darkMode', value);

  T? read<T>(String key) => _box.read(key);
  void write<T>(String key, T value) => _box.write(key, value);
  void remove(String key) => _box.remove(key);
  void clear() => _box.erase();
}

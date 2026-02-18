import 'package:flutter/material.dart';

PreferredSizeWidget customAppBar(String title){
  return AppBar(
    title: Text(title),
    backgroundColor: Color(0xFF002B27),
    foregroundColor: Colors.white,
  );
}
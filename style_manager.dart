import 'package:flutter/material.dart';
import 'colors_manager.dart';

class StyleManager {
  static TextStyle title = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: ColorManager.white,
  );

  static TextStyle label = TextStyle(fontSize: 18, color: ColorManager.grey);

  static TextStyle number = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.bold,
    color: ColorManager.white,
  );
}

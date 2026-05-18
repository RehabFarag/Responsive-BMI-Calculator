import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StyleManager {
  static TextStyle whiteBoldFont = TextStyle(
    color: Colors.white,
    fontSize: 20.sp,
    fontWeight: FontWeight(600),
  );
  static TextStyle greyFont = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight(400),
    color: Colors.grey,
  );
  static TextStyle bigFontWhite = TextStyle(
    fontSize: 40.sp,
    fontWeight: FontWeight(700),
    color: Colors.white,
  );

  static TextStyle calculateStyle = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight(600),
    color: Colors.white,
  );
}

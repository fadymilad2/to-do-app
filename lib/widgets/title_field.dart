import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitleField extends StatelessWidget {
  const TitleField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorHeight: 60.h,

      maxLength: 10,
      style: TextStyle(
        fontSize: 48.sp,
        fontFamily: 'Roboto',
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        border: InputBorder.none,
        hint: Text(
          'Title',
          style: TextStyle(
            fontSize: 48.sp,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
            color: Color(0xff9A9A9A),
          ),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 25.w),
      ),
    );
  }
}

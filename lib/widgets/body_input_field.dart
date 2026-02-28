import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BodyInputField extends StatelessWidget {
  const BodyInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
              maxLines: null,
              style: TextStyle(
                fontSize: 23.sp,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Start writing your note here...',
                hintStyle: TextStyle(
                  fontSize: 23.sp,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w400,
                  color: Color(0xff9A9A9A),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 25.w),
              ),
            );
  }
}
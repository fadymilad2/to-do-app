import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({super.key, required this.onPressed, this.isEdit = false});
  final Function()? onPressed;
  final bool isEdit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 10.w),
      child: IconButton(
        icon: Icon(
          isEdit ? Icons.edit : Icons.check_circle_outline_outlined,
          size: 20.w,
          color: Colors.white,
        ),
        style: IconButton.styleFrom(
          minimumSize: Size(33.w, 33.h),
          backgroundColor: Color(0xff04332D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onPressed,
      ),
    );
  }
}

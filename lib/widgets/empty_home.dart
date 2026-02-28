import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyHome extends StatelessWidget {
  const EmptyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/temp.png',
              width: 350.w,
              height: 287.h,
              fit: BoxFit.cover,
            ),
            Text(
              'Create your first note !',
              style: TextStyle(
                fontSize: 20.sp,
                fontFamily: 'Otama',
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      );
  }
}
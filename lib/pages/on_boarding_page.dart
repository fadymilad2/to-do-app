import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/temp.png',
                width: 282.w,
                height: 231.h,
              ),
              SizedBox(height: 55.h),
              Text(
                'All thoughts. One place.',
                style: TextStyle(
                  fontSize: 48.sp,
                  fontFamily: 'Otama',
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              Text(
                'Dive right in and clear that mind of yours by writing your thoughts down.',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w400,
                  color: Color(0xff686868),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40.h),
              ElevatedButton(
                onPressed: () {
                  Hive.box('settings').put('isCompleted', true);
                  Navigator.pushReplacementNamed(context, 'home');
                },

                style: ElevatedButton.styleFrom(
                  minimumSize: Size(75.w, 75.h),
                  padding: EdgeInsets.symmetric(
                    horizontal: 40.w,
                    vertical: 12.h,
                  ),
                  shape: CircleBorder(),
                  backgroundColor: Color(0xff04332D),
                ),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 24.w,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

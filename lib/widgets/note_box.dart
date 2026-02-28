import 'package:day1/models/note_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoteBox extends StatelessWidget {
  const NoteBox({super.key, required this.note, this.onStatusTap});

  final NoteModel note;
  final VoidCallback? onStatusTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 157.w,
      height: 125.h,
      decoration: BoxDecoration(
        color: Color(0xff04332D),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 15.w, top: 15.h),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'assets/images/Frame.png',
                      width: 35.w,
                      height: 31.h,
                    ),
                    Text(
                      note.id.toString(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontFamily: 'Otama',
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: onStatusTap,
                    child: Container(
                      margin: EdgeInsets.only(right: 8.w, top: 22.h),
                      width: 70.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        color: note.isDone
                            ? Color(0xff00FFDE).withAlpha((0.2 * 255).toInt())
                            : Color(0xffF7DEE3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            note.isDone ? 'Done' : 'Not Done',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontFamily: 'Otama',
                              fontWeight: FontWeight.w400,
                              color: note.isDone
                                  ? Color(0xff60D889)
                                  : Color(0xffCE3A54),
                            ),
                          ),
                          Icon(
                            note.isDone
                                ? Icons.check_circle_rounded
                                : Icons.cancel,
                            size: 12.w,
                            color: note.isDone
                                ? Color(0xff60D889)
                                : Color(0xffCE3A54),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Padding(
                    padding: EdgeInsets.only(right: 8.w, bottom: 8.h),
                    child: Text(
                      note.date,
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                        color: Color(0xffC8C5CB),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              note.title,
              style: TextStyle(
                fontSize: 16.sp,
                fontFamily: 'Otama',
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              note.content,
              style: TextStyle(
                fontSize: 8.sp,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}

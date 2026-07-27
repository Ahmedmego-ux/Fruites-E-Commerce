import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationTypeTitle extends StatelessWidget {
  const NotificationTypeTitle({
    super.key, required this.text,
  });
final String text;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          
          children: [
            Row(
              children: [
                Text(
                  text,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.r,
                    color: Color(0xff0C0D0D),
                  ),
                ),
                SizedBox(width: 6.w),
        
                CircleAvatar(
                  radius: 22 / 2.r,
                  backgroundColor: Color(0xFFEFF8F1),
                  child: Text(
                    '2',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.r,
                      color: Color(0xff1B5E37),
                    ),
                  ),
                ),
              ],
            ),
            Text(
              'تحديد الكل مقروء',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 13.r,
                color: Color(0xff949D9E),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
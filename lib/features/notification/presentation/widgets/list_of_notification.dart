
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListOfNotification extends StatelessWidget {
  const ListOfNotification({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      
         children: List.generate(6, (context){
         return Container(
          margin: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            children: [
              CircleAvatar(
                radius: 59 / 2,
                backgroundImage: AssetImage(
                  'assets/images/notification_test_image.png',
                ),
              ),
              SizedBox(width: 13.w,),
               Expanded(
                 child:Text.rich(
  TextSpan(
    children: [
      TextSpan(
        text: 'خصم ',
        style: TextStyle(
          color: const Color(0xff323232),
          fontSize: 13.r,
          fontWeight: FontWeight.w600,
        ),
      ),
      TextSpan(
        text: '50%',
        style: TextStyle(
          color: Color(0xffEB5757),
          fontSize: 13.r,
          fontWeight: FontWeight.w700,
        ),
      ),
      TextSpan(
        text: ' علي اسعار الفواكه بمناسبه العيد',
        style: TextStyle(
          color: const Color(0xff323232),
          fontSize: 13.r,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  ),
),),
        
       SizedBox(width: 13.w,),
               Text(
        '9 صباحا',
        style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 13.r,
          color: Color(0xff949D9E),
        ),
      ),
            ],
          ),
        );
         }),
        
         
    );
  }
}
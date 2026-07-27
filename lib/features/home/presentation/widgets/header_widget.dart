
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/constants/constant.dart';
import 'package:fruit_ecommerce_app/core/routes/routes.dart';

import '../../../../core/string/app_string.dart';

class HeaderHomeWidgwt extends StatelessWidget {
  const HeaderHomeWidgwt({
    super.key, 
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
        
            Row(
              
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xff5DB957),
                  radius: 22,
                  backgroundImage: AssetImage(AppString.profileImage,),
                ),
                SizedBox(width: 11.w,),
                Column(
                  
                  children: [
                    Text('صباح الخير !..',style: TextStyle(
                      fontSize: 16.r,
                      fontFamily: fontFamily,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff949D9E),
                    ),),
                    SizedBox(height: 5.h,),
                    Text("احمد مجدي ",style: TextStyle(
                      fontSize: 16.r,
                      fontFamily: fontFamily,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff0C0D0D),
                    ),)
                  ],
                )
              ],
            ),
            CircleAvatar(
              
              backgroundColor: Color(0xFFEFF8F1),
        
              child: IconButton(onPressed: ()=>Navigator.pushNamed(context, AppRoutes.notificationView), icon: Icon(Icons.notifications_none_rounded,color: Color(0xff1B5E37),))
              )
          ],
        ),
        SizedBox(height: 16.h,),
      ],
    );
  }
}
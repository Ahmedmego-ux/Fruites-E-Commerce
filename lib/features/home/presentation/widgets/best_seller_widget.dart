
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_text_form_field.dart';

import '../../../../core/constants/constant.dart';

class BestSellerWidget extends StatelessWidget {
  const BestSellerWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text('الأكثر مبيعًا',style: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 16,
        fontFamily: fontFamily,
        color: Color(0xff0C0D0D)
      ),),
    
      Text('المزيد',style: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 13,
        fontFamily: fontFamily,
        color: Color(0xff949D9E),
        decoration: TextDecoration.underline
      ),)
    ],
    );
  }
}

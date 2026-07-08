import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/constants/constant.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_text_form_field.dart';
import 'package:fruit_ecommerce_app/core/string/app_string.dart';
import 'package:svg_flutter/svg.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
  final images = [
  AppString.offerImage,
  AppString.offerImage,
  AppString.offerImage,
];
    return SafeArea(
  child: ListView(
    children: [

      Padding(
        padding:  EdgeInsets.only(left: 16.w,right: 16.w,top: 18.h),
        child: Row(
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
                    Text('احمد مجدي',style: TextStyle(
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

              child: IconButton(onPressed: (){}, icon: Icon(Icons.notifications_none_rounded,color: Color(0xff1B5E37),)))
          ],
        ),
      ),
      SizedBox(height: 16.h,),
      Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.w),
        child: CustomFormTextFormFeild(
          hintText: "ابحث عن ...",
          prefixIcon:   CupertinoIcons.search,
          prefixIconColor: Color(0xff1B5E37),

        sufixIcon: Icons.tune_rounded,
        ),
      ),
      SizedBox(height: 16.h,),
     CarouselSlider.builder(
      
  itemCount: images.length,
  itemBuilder: (context, index, realIndex) {
    return Image.asset(
      images[index],
      fit: BoxFit.contain,
      width: double.infinity,
    );
  },
  options: CarouselOptions(
    height: 158.h,
    autoPlay: true,
    enlargeCenterPage: true,
  ),
)
    ],
  ),
)     
   ;
  }
}
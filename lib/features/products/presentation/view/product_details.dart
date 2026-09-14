import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_button.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_counter.dart';
import 'package:fruit_ecommerce_app/core/string/app_string.dart';
import 'package:svg_flutter/svg.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      body: SingleChildScrollView(
        child: Stack(
          children: [ Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 400.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  image: DecorationImage(
                    image: AssetImage(AppString.productBackground),
                  ),
                ),
                child: Center(
                  child: Image.asset(
                    AppString.watermelonImage,
                    height: 167.h,
                    width: 221.w,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  children: [
                    ListTile(
                      title: Text(
                        'بطيخ',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xff0C0D0D),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '20جنية',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xffF4A91F),
                              ),
                            ),
                            TextSpan(
                              text: '/ الكيلو',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFF8C76D),
                              ),
                            ),
                          ],
                        ),
                      ),
                      trailing: CustomCounter(),
                    ),
                    SizedBox(height: 8.h),
                    RatingWidget(ratingNumber: 200, rating: 4.3),
                    Text(
                      'ينتمي إلى الفصيلة القرعية ولثمرته لُب حلو المذاق وقابل للأكل، وبحسب علم النبات فهي تعتبر ثمار لبيّة، تستعمل لفظة البطيخ للإشارة إلى النبات نفسه أو إلى الثمرة تحديداً',
                      style: TextStyle(
                        color: Color(0xff979899),
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      children: [
                        DetailsInfowidget(titile: 'عام', subtitle: 'الصلاحيه', pathImage: AppString.calendar,),
                        SizedBox(width: 16.w,),
                        DetailsInfowidget(titile: '100%', subtitle: 'اوجانيك', pathImage: AppString.organic,),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        DetailsInfowidget(titile: '80 كالوري', subtitle: '100 جرام', pathImage: AppString.fire,),
                        SizedBox(width: 16.w,),
                        DetailsInfowidget(titile: '4.8 (256)', subtitle: 'Reviews', pathImage: AppString.star,),
                      ],
                    ),
                       SizedBox(height: 24.h),
              CustomButton(text: 'أضف الي السلة'),
                  ],
                ),
              ),
           
              SizedBox(height: 24.h),
            ],
          ),
          Positioned(
            top: 26.h,
            left: 315.w,
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                         radius: 22,
                         child: SvgPicture.asset(AppString.backIcon),
                        ),
            ))
          ]
        ),
      ),
    );
  }
}

class DetailsInfowidget extends StatelessWidget {
  const DetailsInfowidget({
    super.key, required this.titile, required this.subtitle, required this.pathImage,
  });
  final String titile;
  final String subtitle;
  final String pathImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 163,
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 8.w, 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
       border: Border.all(
        width: 1.w,
        color: Color(0xffF1F1F5)
       )
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(titile,style: TextStyle(
        color: Color(0xff23AA49),
        fontWeight: FontWeight.w700,
        fontSize: 16,
      ),),
      subtitle: Text(subtitle,style: TextStyle(
        color: Color(0xff979899),
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),),
      trailing: SvgPicture.asset(pathImage,width: 31,height: 31,),
      ),
    );
  }
}

class RatingWidget extends StatelessWidget {
  const RatingWidget({
    super.key,
    required this.ratingNumber,
    required this.rating,
  });
  final int ratingNumber;
  final double rating;
  String _ratingNumber(int ratingNumber) {
    if (ratingNumber >= 30) {
      return '(30+)';
    } else {
      return '$ratingNumber';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(AppString.star),
        SizedBox(width: 9.w),
        Text(
          '$rating',
          style: TextStyle(
            color: Color(0xff111719),
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        SizedBox(width: 9.w),
        Text(
          _ratingNumber(ratingNumber),
          style: TextStyle(
            color: Color(0xff9796A1),
            fontWeight: FontWeight.w400,
            fontSize: 13,
          ),
        ),
        SizedBox(width: 9.w),
        Text(
          'المراجعه',
          style: TextStyle(
            decoration: TextDecoration.underline,
            color: Color(0xff1B5E37),
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

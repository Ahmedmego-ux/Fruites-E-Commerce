
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/constants/constant.dart';
import 'package:fruit_ecommerce_app/core/routes/routes.dart';
import 'package:fruit_ecommerce_app/core/string/app_string.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, AppRoutes.productDetailsView),
      child: Container(
        padding:EdgeInsets.symmetric(horizontal: 5.w,vertical: 10.h),
        decoration:  BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 10,
      offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
        Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color(0xffFFFFFF)
              ),
              child: Image.asset(AppString.watermelonImage,fit: BoxFit.contain,)),
           //  SizedBox(height: 5.h,),
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text("بطيخ",style: TextStyle(
                      fontFamily: fontFamily,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff0C0D0D),
                      fontSize: 13
                     ),),
                     SizedBox(height: 4.h,),
                     
                     RichText(
                      text: TextSpan(
                      text: '20جنية',
                      style: TextStyle(
                        color: Color(0xffF4A91F),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        fontFamily: fontFamily
                      ),
                      children: [
                        TextSpan(
                      text: '/ الكيلو',
                      style: TextStyle(
                        color: Color(0xffF8C76D),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        fontFamily: fontFamily
                      ),)
            
                      ]
                     ),
                     
                     )
                 
                   ],
                   
                 ),
                 CircleAvatar(
                  radius: 18.r,
                  backgroundColor: Color(0xff1B5E37),
                  child:
                    Icon(Icons.add,color: Color(0xffFFFFFF),)),
                 
               ],
             ),
          ],
          
        ),
        Positioned(
          top: 8.r,
          right: 8.r,
          child: Icon(Icons.favorite_border))
        
        ]
        ),
      ),
    );
  }
}


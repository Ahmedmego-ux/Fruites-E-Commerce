import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_counter.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';
import 'package:fruit_ecommerce_app/core/string/app_string.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(screenName: ''),
      body: Column(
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
                  trailing: CustomCounter()
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

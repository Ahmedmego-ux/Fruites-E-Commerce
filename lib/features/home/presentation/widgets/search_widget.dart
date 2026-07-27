import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';
import 'package:fruit_ecommerce_app/core/string/app_string.dart';
import 'package:svg_flutter/svg.dart';

import '../../../../core/helper_function/custom_text_form_field.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(screenName: 'البحث',
      actions: [
         Padding(
           padding:  EdgeInsets.only(left: 16.w),
           child: CircleAvatar(
                
                backgroundColor: Color(0xFFEFF8F1),
                   
                child: IconButton(onPressed: (){}, icon: Icon(Icons.notifications_none_rounded,color: Color(0xff1B5E37),))),
         )
      ],
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
         // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 16.h,),
             CustomFormTextFormFeild(
            hintText: "ابحث عن ...",
            prefixIcon:   CupertinoIcons.search,
            prefixIconColor: Color(0xff1B5E37),
          
          sufixIcon: Icons.tune_rounded,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppString.emptySearch),
                SizedBox(height: 20.h,),
                Text('البحث',
                 style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff616A6B)
                ),
                
                ),
                SizedBox(height: 18.h,),
                Text('عفوًا... هذه المعلومات غير متوفرة للحظة',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff949D9E)
                ),
                ),
            
            
              ],
            ),
          )
          ],
        ),
      ),
      
    );
  }
}
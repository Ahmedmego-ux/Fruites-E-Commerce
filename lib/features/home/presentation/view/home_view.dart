import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/constants/constant.dart';
import 'package:fruit_ecommerce_app/core/string/app_string.dart';
import 'package:fruit_ecommerce_app/features/home/presentation/widgets/search_and_slider_widget.dart';

import '../widgets/best_seller_widget.dart';
import '../widgets/header_widget.dart';
import '../widgets/product_item.dart';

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
  child: Padding(
     padding:  EdgeInsets.only(left: 16.w,right: 16.w,top: 18.h),
    child: CustomScrollView(
      slivers: [
    
        SliverToBoxAdapter(child: HeaderHomeWidgwt()),
        SliverToBoxAdapter(child: SearchAndSliderWidget(images: images)),
   // SizedBox(height: 16.h,),
    SliverToBoxAdapter(child: BestSellerWidget()),
    
    SliverPadding(
padding: EdgeInsetsGeometry.symmetric(vertical: 16.h),
      sliver: SliverGrid.builder(
        itemCount:6,
        
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        //  mainAxisSpacing: 3,
          crossAxisSpacing: 16.r,
          childAspectRatio: 0.80,
          mainAxisSpacing: 16.r
        ),
         itemBuilder: (context,Index){
          return ProductItem();
      
         }),
    )


      ],
    ),
  ),
)     
   ;
  }
}

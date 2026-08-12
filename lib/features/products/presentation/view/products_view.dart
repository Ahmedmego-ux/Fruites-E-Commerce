

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:fruit_ecommerce_app/core/helper_function/custom_text_form_field.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';
import 'package:fruit_ecommerce_app/core/helper_function/notification_widget.dart';
import 'package:fruit_ecommerce_app/core/string/app_string.dart';
import 'package:fruit_ecommerce_app/features/home/presentation/widgets/best_seller_widget.dart';
import 'package:fruit_ecommerce_app/features/home/presentation/widgets/sliver_gride_widget.dart';
import 'package:fruit_ecommerce_app/features/products/presentation/widgets/filtter_bottom_sheet.dart';
import 'package:svg_flutter/svg.dart';

import '../widgets/sorted_bottom_sheet.dart';


enum SortOption{
   priceLowToHigh,
  priceHighToLow,
  alphabet
}

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        screenName: 'products',
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.directional(end: 16.w),
            child: NotificationWidget(),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 16.h)),

            SliverToBoxAdapter(
              child: CustomFormTextFormFeild(
                hintText: "ابحث عن ...",
                prefixIcon: CupertinoIcons.search,
                prefixIconColor: const Color(0xff1B5E37),
                sufixIcon: Icons.tune_sharp,
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 16.h)),

            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'منتجاتنا',
                    style: TextStyle(
                      color: const Color(0xff0C0D0D),
                      fontWeight: FontWeight.w700,
                      fontSize: 16.r,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          showModalBottomSheet(
                            backgroundColor: Colors.white,
                            showDragHandle: true,
                            useSafeArea: true,
                            isScrollControlled: true,
                            context: context,
                            builder: (BuildContext context) {
                              return FilterBottomSheet();
                            },
                          );
                        },
                        icon: SvgPicture.asset(AppString.swapHorizontal),
                      ),
                      IconButton(
                        onPressed: () {
                          showModalBottomSheet(
                            backgroundColor: Colors.white,
                            showDragHandle: true,
                            useSafeArea: true,
                            isScrollControlled: true,
                            context: context,
                            builder: (BuildContext context) {
                              return SortedBottomSheet();
                            },
                          );
                        },
                        icon: Icon(Icons.swap_vert, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 8.h)),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 95.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  separatorBuilder: (_, __) => SizedBox(width: 9.w),
                  itemBuilder: (_, __) => const CategoryItemWidget(),
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 24.h)),

            SliverToBoxAdapter(child: const BestSellerWidget()),
            SliverToBoxAdapter(child: SizedBox(height: 8.h)),

            SliverGrideWidget(itemCount: 6),
          ],
        ),
      ),
    );
  }
}





class CategoryItemWidget extends StatelessWidget {
  const CategoryItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 32.r,
          backgroundColor: Color(0xffF3F5F7),
          child: Image.asset(
            'assets/images/avocato.png',
            width: 36,
            height: 36,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          'افوكادو',
          style: TextStyle(
            color: Color(0xff0C0D0D),
            fontWeight: FontWeight.w600,
            fontSize: 13.r,
          ),
        ),
      ],
    );
  }
}

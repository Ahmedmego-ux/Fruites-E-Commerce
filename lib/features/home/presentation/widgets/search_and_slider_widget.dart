
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_text_form_field.dart';
import 'package:fruit_ecommerce_app/core/routes/routes.dart';

class SearchAndSliderWidget extends StatelessWidget {
  const SearchAndSliderWidget({
    super.key,
    required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomFormTextFormFeild(
          onTap: () => Navigator.pushNamed(context, AppRoutes.searchWidget),
          readOnly: true,
          hintText: "ابحث عن ...",
          prefixIcon:   CupertinoIcons.search,
          prefixIconColor: Color(0xff1B5E37),
        
        sufixIcon: Icons.tune_rounded,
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
              viewportFraction: 0.9,
              padEnds: false,
              height: 158.h,
              autoPlay: true,
              enlargeCenterPage: false,
              enableInfiniteScroll: false,
            ),
            ),
      ],
    );
  }
}
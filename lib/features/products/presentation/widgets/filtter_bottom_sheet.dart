

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_button.dart';
import 'package:fruit_ecommerce_app/core/string/app_string.dart';
import 'package:svg_flutter/svg.dart';

import '../view/products_view.dart';

class FilterBottomSheet extends StatefulWidget {
  FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

late RangeValues currentRangeValues;
TextEditingController startController = TextEditingController();
TextEditingController endController = TextEditingController();

@override
class _FilterBottomSheetState extends State<FilterBottomSheet> {
  void initState() {
    currentRangeValues = RangeValues(50, 60);
    startController.text = currentRangeValues.start.toStringAsFixed(0);

    endController.text = currentRangeValues.end.toStringAsFixed(0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 24.h,
        left: 16.w,
        right: 16.w,
      ),
      child: SizedBox(
        width: double.infinity,
        child: InkWell(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'تنصيف حسب :',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff0C0D0D),
                ),
              ),
              SizedBox(height: 19.h),
              Row(
                children: [
                  SvgPicture.asset(AppString.tag),
                  SizedBox(width: 8.w),
                  Text(
                    'السعر :',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff181001),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 11.h),
              Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: RangeValueTextField(
                      controller: startController,
                      onEditingComplete: () {
                        final value = double.tryParse(startController.text);

                        if (value != null &&
                            value >= 0 &&
                            value <= 300 &&
                            value < currentRangeValues.end) {
                          setState(() {
                            currentRangeValues = RangeValues(
                              value,
                              currentRangeValues.end,
                            );
                          });
                        } else
                          startController.text = currentRangeValues.start
                              .toStringAsFixed(0);
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Text(
                      'الي',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: Color(0xff0C0D0D),
                      ),
                    ),
                  ),

                  Expanded(
                    child: RangeValueTextField(
                      controller: endController,
                      onEditingComplete: () {
                        final value = double.tryParse(endController.text);
                        if (value != null &&
                            value >= 0 &&
                            value <= 300 &&
                            value > currentRangeValues.start) {
                          setState(() {
                            currentRangeValues = RangeValues(
                              currentRangeValues.start,
                              value,
                            );
                          });
                        } else
                          endController.text = currentRangeValues.end
                              .toStringAsFixed(0);
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  valueIndicatorShape: RoundedRectSliderValueIndicatorShape(),
                  valueIndicatorTextStyle: TextStyle(
                    color: Color(0xff1B5E37),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  valueIndicatorStrokeColor: Color(0xff1B5E37),
                  valueIndicatorColor: Colors.white,
                  showValueIndicator: ShowValueIndicator.alwaysVisible,
                ),

                child: RangeSlider(
                  labels: RangeLabels(
                    "\$${currentRangeValues.start.floor()}",
                    "\$${currentRangeValues.end.floor()}",
                  ),
                  inactiveColor: Color(0xffEEEEEE),
                  activeColor: Color(0xff1B5E37),
                  min: 0,
                  max: 300,
                  values: currentRangeValues,
                  onChanged: (values) {
                    setState(() {
                      currentRangeValues = values;
                      startController.text = values.start.floor().toString();
                      endController.text = values.end.floor().toString();
                    });
                  },
                ),
              ),
              CustomButton(text: 'تصفية'),
            ],
          ),
        ),
      ),
    );
  }
}



class RangeValueTextField extends StatelessWidget {
  const RangeValueTextField({
    super.key,
    required this.controller,
    required this.onEditingComplete,
  });

  final TextEditingController controller;
  final VoidCallback onEditingComplete;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36.h,
      child: TextField(
        onTapOutside: (_) {
          onEditingComplete();
          FocusScope.of(context).unfocus();
        },
        onEditingComplete: onEditingComplete,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        controller: controller,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              width: 0.5.w,
              color: const Color(0xffCDD2DE),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              width: 0.5.w,
              color: const Color(0xffCDD2DE),
            ),
          ),
        ),
        style: TextStyle(
          color: const Color(0xff888FA0),
          fontSize: 13.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}

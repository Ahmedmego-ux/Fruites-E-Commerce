import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_button.dart';

import '../view/products_view.dart';
class SortedBottomSheet extends StatefulWidget {
   SortedBottomSheet({
    super.key,
  });

  @override
  State<SortedBottomSheet> createState() => _SortedBottomSheetState();
}

class _SortedBottomSheetState extends State<SortedBottomSheet> {
  SortOption? selectedOption;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom:
            MediaQuery.of(context).viewInsets.bottom +
            24.h,
        left: 16.w,
        right: 16.w,
      ),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              'ترتيب حسب :',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: Color(0xff0C0D0D),
              ),
            ),
            SizedBox(height: 19.h),
             
             RadioItem(selectedOption: selectedOption, onChanged: (value) =>setState(() {
                selectedOption=value;
              }), lable: 'السعر ( الأقل الي الأعلي )', value: SortOption.priceHighToLow,),
                RadioItem(selectedOption: selectedOption, onChanged: (value) =>setState(() {
                selectedOption=value;
              }), lable: 'السعر ( الأعلي الي الأقل )', value: SortOption.priceLowToHigh,),
               RadioItem(selectedOption: selectedOption, onChanged: (value) =>setState(() {
                selectedOption=value;
              }), lable: 'الابجدية', value: SortOption.alphabet,), 
              
               CustomButton(text: 'تصفية'),


          ],
        ),
      ),
    );
  }
}


class RadioItem extends StatelessWidget {
  const RadioItem({
    super.key,
    required this.selectedOption, required this.onChanged, required this.lable,required this.value,
  });

  final SortOption? selectedOption;
  final SortOption value;
  final ValueChanged onChanged;
  final String lable;

  @override
  Widget build(BuildContext context) {
    return RadioListTile<SortOption>(
     value: value,
     groupValue: selectedOption,
     activeColor: Color(0xff1B5E37),
     title: Text(lable, style: TextStyle(
       fontSize: 13,
       fontWeight: FontWeight.w700,
       color: Color(0xff0C0D0D),
     ),),
     onChanged: onChanged
     
    );
  }
}

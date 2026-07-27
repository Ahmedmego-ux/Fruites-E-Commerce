
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'product_item.dart';

class SliverGrideWidget extends StatelessWidget {
  const SliverGrideWidget({
    super.key, required this.itemCount,
  });
final int itemCount;
  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      itemCount:itemCount,
      
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      //  mainAxisSpacing: 3,
        crossAxisSpacing: 16.r,
        childAspectRatio: 0.80,
        mainAxisSpacing: 16.r
      ),
       itemBuilder: (context,Index){
        return ProductItem();
    
       });
  }
}

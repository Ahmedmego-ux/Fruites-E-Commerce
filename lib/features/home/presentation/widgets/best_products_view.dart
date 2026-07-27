import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';
import 'package:fruit_ecommerce_app/features/home/presentation/widgets/sliver_gride_widget.dart';

class BestProductsView extends StatelessWidget {
  const BestProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(screenName: 'الأكثر مبيعًا',
      actions: [
         Padding(
           padding:  EdgeInsets.only(left: 15.r),
           child: CircleAvatar(
                
                backgroundColor: Color(0xFFEFF8F1),
                   
                child: IconButton(onPressed: (){},
                 icon: Icon(Icons.notifications_none_rounded,color: Color(0xff1B5E37),
                 )
                 )
                 ),
         )
      ],
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.w),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 24.h,),),
            SliverToBoxAdapter(
              child:  Text('الأكثر مبيعًا',style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 16,
         
          color: Color(0xff0C0D0D)
        ),),
            ),
             
             SliverPadding(
              padding: EdgeInsets.symmetric(vertical: 16.r),
              sliver: SliverGrideWidget(itemCount: 20,))

          ],
        ),
      ),
    );
  }
}
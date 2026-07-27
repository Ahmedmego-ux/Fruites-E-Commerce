
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';
import 'package:fruit_ecommerce_app/features/notification/presentation/widgets/list_of_notification.dart';
import 'package:fruit_ecommerce_app/features/notification/presentation/widgets/notification_type_title.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(screenName: 'الاشعارات'),
      body: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 18.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              NotificationTypeTitle(text: 'جديد',),
              SizedBox(height: 16.h),
              ListOfNotification(),
               NotificationTypeTitle(text: 'في وقت سابق',),
              SizedBox(height: 16.h),
              ListOfNotification(),
            ],
          ),
        ),
      ),
    );
  }
}




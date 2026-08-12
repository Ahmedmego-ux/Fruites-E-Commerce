
import 'package:flutter/material.dart';
import 'package:fruit_ecommerce_app/core/routes/routes.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      
      backgroundColor: Color(0xFFEFF8F1),
            
      child: IconButton(onPressed: ()=>Navigator.pushNamed(context, AppRoutes.notificationView), icon: Icon(Icons.notifications_none_rounded,color: Color(0xff1B5E37),))
      );
  }
}
import 'package:flutter/material.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(screenName: "profile"),
    );
  }
}
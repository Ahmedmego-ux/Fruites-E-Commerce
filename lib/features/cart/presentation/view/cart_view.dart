import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(screenName: 'السلة'),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(screenName: 'products'),
    );
  }
}
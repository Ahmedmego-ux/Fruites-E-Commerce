import 'package:flutter/material.dart';
import 'package:fruit_ecommerce_app/features/cart/presentation/view/cart_view.dart';
import 'package:fruit_ecommerce_app/features/home/presentation/view/home_view.dart';
import 'package:fruit_ecommerce_app/features/products/presentation/view/products_view.dart';
import 'package:fruit_ecommerce_app/features/profile/presentation/view/profile_view.dart';

import 'core/helper_function/custom_navigation_bar.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
    int currentIndex =0 ;
  @override
  
  final pages=[
    HomeView(),
     ProductsView(),
    CartView(),
    ProfileView(),

  ];
 
  @override
  Widget build(BuildContext context) {
    
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
      backgroundColor: Colors.white,
        body: IndexedStack(
          index: currentIndex,
          children:pages
          
        ),
        bottomNavigationBar: CustomNavigationBar(index: currentIndex, onItemTapped: (int value) =>setState(() {
          currentIndex=value;
        })
        ,),
      ),
    );
  }
}

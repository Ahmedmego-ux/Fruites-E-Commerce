
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({
    super.key, required this.index, required this.onItemTapped,
  });
final int index;
final ValueChanged<int> onItemTapped;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      
      height: 70.h,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -2),
            blurRadius: 7.r,
            color: Color(0xff000000).withOpacity(0.1.r)
          )
        ],
        color:Color(0xffFFFFFF),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
           topRight: Radius.circular(30.r)
        )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavigationItem(isSelected: index==0, onTap:()=> onItemTapped(0), icon: Icons.home, lable: 'الرئيسية'),
          NavigationItem(isSelected: index==1, onTap: ()=> onItemTapped(1), icon: Icons.storefront_outlined, lable: 'المنتجات '),
          NavigationItem(isSelected: index==2, onTap: ()=> onItemTapped(2), icon: Icons.shopping_cart_outlined, lable: 'السلة'),
          NavigationItem(isSelected: index==3, onTap: ()=> onItemTapped(3), icon: Icons.person_outline_rounded, lable: 'الحساب'),
        ],
      ),
    );
  }
}

class NavigationItem extends StatelessWidget {
  const NavigationItem({
    super.key,
    required this.isSelected, required this.onTap, required this.icon, required this.lable,
  });
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final String lable;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
         duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          color:isSelected? Color(0xFFF1F0EE):null
        ),
      child: Row(children: [
        CircleAvatar(
          
          radius: 15.r,
          backgroundColor: isSelected?Color(0xff1B5E37):Colors.white ,
          child: Icon(icon,color:isSelected?Color(0xffFFFFFF): Color(0xff4E5556),),
        ),
        SizedBox(width: 4.w,),
      isSelected==true?Text(lable,style: TextStyle(
        color: Color(0xff1B5E37)
      ),):SizedBox(),
      
      ],),
      ),
    );
  }
}
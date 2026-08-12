import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCounter extends StatefulWidget {
  CustomCounter({super.key});

  @override
  State<CustomCounter> createState() => _CustomCounterState();
}

class _CustomCounterState extends State<CustomCounter> {
  int quantity = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: Color(0xff1B5E37),
          child: IconButton(
            onPressed: () {
              setState(() {
                quantity++;
              });
            },
            icon: Icon(Icons.add,color: Color(0xffFFFFFF),),
          ),
        ),
        SizedBox(width: 16.w,),
        Text(
          '$quantity',
          style: TextStyle(
            color: Color(0xff06140C),
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
  SizedBox(width: 16.w,),
        CircleAvatar(
          backgroundColor: Color(0xffF3F5F7),
          child: IconButton(
            onPressed: () {
              if (quantity != 0) {
                setState(() {
                  quantity--;
                });
              } else
                return;
            },
            icon: Icon(Icons.remove,color: Color(0xff979899),),
          ),
        ),
      ],
    );
  }
}

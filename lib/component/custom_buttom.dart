import 'package:flutter/material.dart';


class bottum extends StatelessWidget {
   bottum({super.key,
     required this.ontap,
     required this.color,
     required this.text});
Function() ontap;
Color color;
String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(color: color,
            borderRadius: BorderRadius.circular(8)),
        child: Text(text,style: TextStyle(color: Color(0xff274460),fontSize: 14 , fontWeight: FontWeight.w400),),
      ),
    );
  }
}

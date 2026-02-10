import 'package:chat_setup/model/message.dart';
import 'package:flutter/material.dart';



    class bubble extends StatelessWidget {
       bubble({super.key, required this.cut });
       Message? cut;
      @override
      Widget build(BuildContext context) {
        return  Padding(
          padding: const EdgeInsets.only(right:90),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: EdgeInsetsGeometry.all(16),
              margin: EdgeInsetsGeometry.all(16)
              ,
              decoration: BoxDecoration(
                  color:Color(0xff274460) ,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(32),
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  )
              ),

              child: Text(cut!.message,style: TextStyle(color: Colors.white , fontSize: 18),textAlign: TextAlign.center,),
            ),
          ),
        );
      }
    }




class bubbleFriend extends StatelessWidget {
  bubbleFriend({super.key, required this.cut });
  Message? cut;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(left:90),
      child: Align(
        alignment: Alignment.centerRight,
        child: Container(

          padding: EdgeInsetsGeometry.all(16),
          margin: EdgeInsetsGeometry.all(16)
          ,
          decoration: BoxDecoration(
              color:Color(0xff006E90),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              )
          ),

          child: Text(cut!.message,style: TextStyle(color: Colors.white , fontSize: 18),textAlign: TextAlign.center,),
        ),
      ),
    );
  }
}

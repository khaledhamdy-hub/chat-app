import 'package:flutter/material.dart';



class loginItem extends StatelessWidget {
   loginItem({ required this.hintText ,  this.onChanged , this.obscuretext});
  String hintText;
 Function(String)? onChanged;
 bool? obscuretext ;
 Function(String)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if(value!.isEmpty){
          return "required value";
        }

      } ,
      style: TextStyle(color: Colors.white , fontSize: 18),
      obscureText: obscuretext!,

      onChanged: onChanged ,
      decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.white),
          border: OutlineInputBorder(),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white,width: 2)
                  ,borderRadius: BorderRadius.circular(5)
          ),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white,width: 2)
              ,borderRadius: BorderRadius.circular(5)

          )

      ),
    );
  }
}

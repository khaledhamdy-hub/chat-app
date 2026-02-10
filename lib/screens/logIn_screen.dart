import 'package:chat_setup/component/custom_buttom.dart';
import 'package:chat_setup/component/textfield.dart';
import 'package:chat_setup/screens/chat_screen.dart';
import 'package:chat_setup/screens/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:chat_setup/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';



class loginScreen extends StatefulWidget {
  const loginScreen({super.key});

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  String? emailAddress;
  String? password;
  GlobalKey<FormState> formkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff274460),
      body: Form(
        key: formkey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(
            children: [
              SizedBox(height: 150,),
              Image(image: AssetImage("assets/image/scholar.png")),
              Text("Scholar Chat",style: TextStyle(color: Colors.white , fontFamily:"Pacifico" , fontSize: 32 ,fontWeight: FontWeight.w500 ),),
              SizedBox(height: 80,),
              Row(
                children: [
                  Text("LOGIN",style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w500 ),),
                ],
              ),
              SizedBox(height: 15,),
              loginItem(hintText: "Email" , obscuretext: false,onChanged:(data){
                emailAddress = data ;
              },),
              SizedBox(height: 10,),
              loginItem(hintText: "Password" , obscuretext: true,onChanged:(data){
                password = data ;
              } ,),
              SizedBox(height: 25,),
              bottum(color: Colors.white,text: "LOGIN"
                ,ontap: () async {
                if (formkey.currentState!.validate()){
                  try {
                    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                        email: emailAddress!,
                        password: password!
                    );
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("login successfully")));
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>chatScreen(emailaddress:emailAddress ,)));
                  } on FirebaseAuthException catch (e) {

                    if (e.code == 'empty reCAPTCHA token') {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("No user found for that email. ")));
                    } else if (e.code == 'wrong-password') {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wrong password provided for that user. ")));
                    }
                  }

                }
                },),
              SizedBox(height: 10,),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Text("don't have an acount ?" ,style: TextStyle(color: Colors.white),),
                  GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>registerPage()));
                      },
                      child: Text(" Register" , style: TextStyle(color: Color(0xff97AEC7)),))
              ],)


            ],
          ),
        ),
      ),
    );
  }
}

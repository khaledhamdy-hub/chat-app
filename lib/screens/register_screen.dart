import 'package:chat_setup/component/custom_buttom.dart';
import 'package:chat_setup/component/textfield.dart';
import 'package:chat_setup/screens/logIn_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';




class registerPage extends StatelessWidget {
   registerPage({super.key});

  String? emailAddress ;

  String? password ;

  bool isloading=false ;

GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xff274460),
        body: Form(
          key: formkey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 150,),
                  Image(image: AssetImage("assets/image/scholar.png")),
                  Text("Scholar Chat",style: TextStyle(color: Colors.white , fontFamily:"Pacifico" , fontSize: 32 ,fontWeight: FontWeight.w500 ),),
                  SizedBox(height: 80,),
                  Row(
                    children: [
                      Text("REGISTER",style: TextStyle(color: Colors.white , fontSize: 22 , fontWeight: FontWeight.w500 ),),
                    ],
                  ),
                  SizedBox(height: 15,),
                  loginItem(hintText: "Email" , onChanged: (data){
                    emailAddress = data ;
                  },obscuretext: false,),
                  SizedBox(height: 10,),
                  loginItem(hintText: "Password" , onChanged: (data){
                    password = data ;
                  },
                  obscuretext: true,),
                  SizedBox(height: 25,),

                  bottum(color: Colors.white,text: "REGISTER",
                    ontap: () async {
                    bool issuccess = false ;
                      if (formkey.currentState!.validate()) {
                        isloading = true ;

                        try {
                          final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                            email: emailAddress!,
                            password: password!,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Registration Successful")));
                          Navigator.pushNamed(context, "chat");
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("password is weak")));
                          } else if (e.code == 'email-already-in-use') {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("this email is already in use")));
                          }
                        }catch (e) {
                          print(e);
                        }

                        isloading = false ;
                      }

                    }
                  ),

                  SizedBox(height: 10,),
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("already have an account ?" ,style: TextStyle(color: Colors.white),),
                      GestureDetector(
                          onTap: (){
                            Navigator.pop(context);
                          },
                          child: Text(" Login" , style: TextStyle(color: Color(0xff97AEC7)),))
                    ],)


                ],
              ),
            ),
          ),
        ),
    );
  }
}

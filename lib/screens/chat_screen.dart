import 'package:chat_setup/component/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/message.dart';

class chatScreen extends StatefulWidget {
   chatScreen({super.key,required this.emailaddress});
   String? emailaddress;

  @override
  State<chatScreen> createState() => _chatScreenState();
}

class _chatScreenState extends State<chatScreen> {
  CollectionReference messages = FirebaseFirestore.instance.collection('masseges');

  String? data;
  TextEditingController controller = TextEditingController();

  final ScrollController _controller = ScrollController();

// This is what you're looking for!
  void _scrollDown() {
    _controller.animateTo(
      0,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
      return  StreamBuilder<QuerySnapshot>(
        stream: messages.orderBy('date',descending: true).snapshots(),
      builder: (context,Snapshot){

        if (Snapshot.hasData) {
          List<Message> messageslist = [];
          for(int i=0 ; i<Snapshot.data!.docs.length ; i++ ){
            messageslist.add(Message.fromJson(Snapshot.data!.docs[i].data()));
          }

          return Scaffold(
            appBar: AppBar(
              toolbarHeight: 80,
              automaticallyImplyLeading: false,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      height: 80,
                      child: Image.asset("assets/image/scholar.png")
                  ),
                  Text("Chat", style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w500),)
                ],),
              backgroundColor: Color(0xff274460),
              centerTitle: true,
            ),
            body: Column(
              children: [
                Expanded(
                  flex: 6,
                  child: ListView.builder(reverse: true,controller:_controller ,itemCount: messageslist.length,itemBuilder: (context, index) {
                    return messageslist[index].id == widget.emailaddress
                        ? bubble(cut:messageslist[index],):bubbleFriend(cut: messageslist[index]);

                  },),
                ),
                Expanded(flex: 1, child: Container(
                  child: Padding(
                    padding: const EdgeInsets.only(
                        right: 10, left: 10, top: 20),
                    child: TextFormField(
                        controller: controller,
                        onChanged: (value) {
                          data = value;
                        },
                        decoration: InputDecoration(
                            hintText: "Send message",
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                              borderSide: BorderSide(
                                  color: Colors.grey, width: 2),),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(13),
                              borderSide: BorderSide(
                                  color: Colors.grey, width: 2),)
                            ,
                            suffixIcon: IconButton(onPressed: () {
                              messages.add({
                                'message': data,
                                'date': DateTime.now(),
                                'id': widget.emailaddress
                              });
                              controller.clear();

                              _scrollDown();


                            }, icon: Icon(Icons.send)),
                            suffixIconColor: Color(0xff274460)


                        )
                    ),
                  ),
                ))
              ],
            ),


          );
        }else{
          return Center(child: CircularProgressIndicator());

        }
      });


          }
}







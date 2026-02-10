class Message {
  String message;
  String id;
  Message(this.message , this.id);  //متحطش {}
  factory Message.fromJson(data){
    return Message(
      data['message'],
      data['id']);
  }
}
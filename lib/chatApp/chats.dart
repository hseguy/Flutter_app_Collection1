import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class chats extends StatefulWidget {
  const chats({super.key});

  @override
  State<chats> createState() => _chatsState();
}

class _chatsState extends State<chats> {
  late TextEditingController _controller = TextEditingController();
  String chatId = "123";
  String currentUserId="456";
  String otherUserId="789";

  sendMessage(String text) async {
    final messageref=FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc();
    await messageref.set({
      'senderId':currentUserId,
      'text':text.trim(),
      'timestamp':FieldValue.serverTimestamp()
    });
    await FirebaseFirestore.instance.collection('chats')
    .doc(chatId).update({
      'lastMessage':text.trim(),
      'lastUpdated':FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot>getMessages(){
    return FirebaseFirestore.instance.collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp',descending: false)
        .snapshots();
  }


  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //back button
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Icon(Icons.arrow_back, color: Colors.black, size: 30),
                  ),
                ),

                //left side item

                //right side item


                StreamBuilder<QuerySnapshot>(
                    stream: getMessages(),
                    builder: (context,snapshot)
                {
                  if(snapshot.connectionState ==
                  ConnectionState.waiting){
                    return const CircularProgressIndicator();
                  }
                  if(!snapshot.hasData || snapshot.data!.docs.isEmpty){
                    return const Text("No data available");
                  }
                  final messages= snapshot.data!.docs;
                  return SizedBox(
                    height:size.height/2,
                    width: size.width,
                    child: ListView.builder(
                      padding:const EdgeInsets.only(bottom:10),
                      itemCount: (messages.length),
                      itemBuilder:(context,index){
                        var msg=messages[index];
                        final isMe=msg['senderId']==currentUserId;
                        return isMe?
                            //rightside
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: size.width / 1.2,
                              padding: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                              margin: const EdgeInsets.only(right: 15, top: 10),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Text(
                                  msg["text"],
                                maxLines: 1,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        )
                        :
                        //left
                        Container(
                          width: size.width / 1.2,
                          padding: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
                          margin: const EdgeInsets.only(left: 15),
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            msg["text"],
                            maxLines: 1,
                            style: const TextStyle(color: Colors.black),
                          ),
                        )
                        ;
                      }),
                  );
                })
              ],
            ),


          Container(
            width: size.width,
            color: Colors.grey,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: size.width / 1.25,
                  padding: const EdgeInsets.only(left: 15),
                  child: TextField(
                    maxLines: 1,
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    onSubmitted: (var text) {},
                    onEditingComplete: () {},
                    onChanged: (var text) {},
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: (){
                    var abc=_controller.text;
                    sendMessage(abc);
                    setState(() {
                      _controller.clear();
                    });
                  },

                child:const Padding(
                  padding: EdgeInsets.only(left: 5, right: 15),
                  child: Icon(Icons.send, color: Colors.white, size: 30),
                ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
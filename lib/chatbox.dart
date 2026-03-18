import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dattingapp/chatservices.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';


class chatbox extends StatefulWidget {
  final String username;
  final String receiverUserId;
  final String userId;


  chatbox({
    Key? key,
    required this.username,
    required this.receiverUserId,
    required this.userId,

  }) : super(key: key);

  @override
  _chatboxState createState() => _chatboxState();
}

class _chatboxState extends State<chatbox> {
  final TextEditingController _messageController = TextEditingController();
  final ChatServices _chatServices = ChatServices();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assests/datting app background 11.jpeg'),
                fit: BoxFit.cover),
          ),
          child: Stack(
            children: [
              Container(
                color: Colors.black54,
              ),
              Container(
                decoration: BoxDecoration(color: Colors.black54),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 60),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.arrow_back),
                          color: Colors.white,
                        ),
                        /*Padding(padding: EdgeInsets.only(),
                          child: SizedBox(
                            height: 30,
                            width: 30,
                            child: CircleAvatar(),
                          )
                        ),*/
                        SizedBox(width: 10),
                        Text(
                          widget.username,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Expanded(
                    child: _buildMessageList(),
                  ),
                  _buildMessageInput(),
                ],
              ),
            ],
          )),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.only(bottom: 30,left: 15,right: 15),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
                style: TextStyle(color: Colors.white),
                controller: _messageController,
                decoration: InputDecoration(
                  label: Text(
                    'Type Here...',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a message';
                  }
                  return null;
                }),
          ),
          IconButton(
            icon: Icon(
              Icons.send,
              color: Colors.pinkAccent,
              size: 33,
            ),
            onPressed: () {
              _sendMessage();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    return Expanded(
      child: ListView(
        reverse: true, // To start scrolling from the bottom
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        children: [
          StreamBuilder(
            stream: _chatServices.getMessages(
              widget.receiverUserId,
              _firebaseAuth.currentUser!.uid,
            ),
            builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Center(child: Text('No messages',style: TextStyle(color: Colors.white),));
              }
              return Column(
                children: snapshot.data!.docs.map((document) {
                  return _buildMessage(document);
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(DocumentSnapshot document) {
    Map<String, dynamic> data = document.data() as Map<String, dynamic>;
    bool isCurrentUser = data['senderId'] == _firebaseAuth.currentUser!.uid;
    Timestamp timestamp = data['timestamp'];
    DateTime dateTime =
    DateTime.fromMillisecondsSinceEpoch(timestamp.seconds * 1000);
    String time = '${dateTime.hour}:${dateTime.minute}'; // Format hours and minutes

    return Container(
      alignment: isCurrentUser ? Alignment.centerRight : Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isCurrentUser ? Colors.red : Colors.pink,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  data['message'],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    time,
                    style: TextStyle(fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }



  void _sendMessage() async {
    String message = _messageController.text.trim();
    if (message.isNotEmpty) {
      await _chatServices.sendMessage(widget.receiverUserId, message);
      _messageController.clear();
    }
  }
}

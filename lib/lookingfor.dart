import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dattingapp/imagepage.dart';
import 'package:flutter/material.dart';

class lookingfor extends StatefulWidget {
  final String userId;

  const lookingfor({super.key, required this.userId});

  @override
  State<lookingfor> createState() => _lookingforState();
}

class _lookingforState extends State<lookingfor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromARGB(223, 207, 195, 204),
                Color.fromARGB(102, 152, 99, 146),
                Color(0x66F25FB0),
                Color.fromARGB(102, 229, 7, 184),
              ],
            )),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 60, left: 30),
                  child: Text(
                    "Right now you are looking for!?",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                ),
                Row(
                  children: [
                    Padding(
                        padding: EdgeInsets.only(
                          top: 40,
                          left: 30,
                        ),
                        child: TextButton(
                          onPressed: () {
                            CollectionReference collref =
                            FirebaseFirestore.instance.collection('users');
                            collref.doc(widget.userId).set(
                                {'Looking For': 'Still figuring it out'},
                                SetOptions(merge: true));
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ImagePage(
                                      userId: widget.userId,
                                    )));
                          },
                          child: SizedBox(
                            width: 90,
                            height: 130,
                            child: Column(
                              children: [
                                Text(
                                  '💘',
                                  style: TextStyle(fontSize: 35),
                                ),
                                Text(
                                  'Long-term,\nOpen to\nShort',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 17, color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        )),
                    Padding(
                        padding: EdgeInsets.only(
                          top: 40,
                        ),
                        child: TextButton(
                          onPressed: () {
                            CollectionReference collref =
                            FirebaseFirestore.instance.collection('users');
                            collref.doc(widget.userId).set(
                                {'Looking For': 'New friends'},
                                SetOptions(merge: true));
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ImagePage(
                                      userId: widget.userId,
                                    )));
                          },
                          child: SizedBox(
                            width: 90,
                            height: 130,
                            child: Column(
                              children: [
                                Text(
                                  '😍',
                                  style: TextStyle(fontSize: 35),
                                ),
                                Text(
                                  'Long-term,\nOpen to\nShort',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 17, color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        )),
                    Padding(
                        padding: EdgeInsets.only(
                          top: 60,
                        ),
                        child: TextButton(
                          onPressed: () {
                            CollectionReference collref =
                                FirebaseFirestore.instance.collection('users');
                            collref.doc(widget.userId).set({
                              'Looking For': 'Short term open to long',
                            }, SetOptions(merge: true));
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ImagePage(
                                          userId: widget.userId,
                                        )));
                          },
                          child: SizedBox(
                            width: 90,
                            height: 130,
                            child: Column(
                              children: [
                                Text(
                                  '🥂',
                                  style: TextStyle(fontSize: 35),
                                ),
                                Text(
                                  'Short-term,\nopen to\nlong',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 17, color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ))
                  ],
                ),
                Row(
                  children: [
                    Padding(
                        padding: EdgeInsets.only(top: 40, left: 30),
                        child: TextButton(
                          onPressed: () {
                            CollectionReference collref =
                                FirebaseFirestore.instance.collection('users');
                            collref.doc(widget.userId).set(
                                {'Looking For': 'Short term'},
                                SetOptions(merge: true));
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ImagePage(
                                          userId: widget.userId,
                                        )));
                          },
                          child: SizedBox(
                            width: 90,
                            height: 130,
                            child: Column(
                              children: [
                                Text(
                                  '🎉',
                                  style: TextStyle(fontSize: 35),
                                ),
                                Text(
                                  'Short Term\npartner',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 17, color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        )),
                    Padding(
                        padding: EdgeInsets.only(
                          top: 40,
                        ),
                        child: TextButton(
                          onPressed: () {
                            CollectionReference collref =
                                FirebaseFirestore.instance.collection('users');
                            collref.doc(widget.userId).set(
                                {'Looking For': 'New friends'},
                                SetOptions(merge: true));
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ImagePage(
                                          userId: widget.userId,
                                        )));
                          },
                          child: SizedBox(
                            width: 90,
                            height: 130,
                            child: Column(
                              children: [
                                Text(
                                  '👋',
                                  style: TextStyle(fontSize: 35),
                                ),
                                Text(
                                  'New\n friends',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 17, color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        )),
                    Padding(
                        padding: EdgeInsets.only(
                          top: 40,
                        ),
                        child: TextButton(
                          onPressed: () {
                            CollectionReference collref =
                                FirebaseFirestore.instance.collection('users');
                            collref.doc(widget.userId).set(
                                {'Looking For': 'Still figuring it out'},
                                SetOptions(merge: true));
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ImagePage(
                                          userId: widget.userId,
                                        )));
                          },
                          child: SizedBox(
                            width: 90,
                            height: 130,
                            child: Column(
                              children: [
                                Text(
                                  '🤔',
                                  style: TextStyle(fontSize: 35),
                                ),
                                Text(
                                  'Still\n figuring it\n out',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 17, color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        )),
                  ],
                ),
              ],
            )));
  }
}

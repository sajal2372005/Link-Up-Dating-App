import 'package:dattingapp/interested.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// Assuming you have the birthdate page

class Gender extends StatefulWidget {
  final String userId;

  const Gender({Key? key, required this.userId}) : super(key: key);

  @override
  _GenderState createState() => _GenderState();
}

class _GenderState extends State<Gender> {
  String? gender;

  @override
  void initState() {
    super.initState();
    Firebase.initializeApp().then((value) {
      print('Firebase initialized');
    }).catchError((error) {
      print('Error initializing Firebase: $error');
    });
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  void _saveGender() {
    if (gender != null) {
      _firestore.collection('users').doc(widget.userId).set({
        'gender': gender,
      }, SetOptions(merge: true)).then((value) {
        print('Gender saved to Firestore: $gender');
        // Navigate to the next screen
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => Gender2(userId: widget.userId)));
      }).catchError((error) {
        print('Error saving gender to Firestore: $error');
      });
    } else {
      print('Please select a gender');
    }
  }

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
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 60, left: 25),
                  child: Text(
                    "What's Your gender?",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 40),
                  child: RadioListTile(
                    value: 'Male',
                    groupValue: gender,
                    title: Text('Male',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 18)),
                    onChanged: (value) {
                      setState(() {
                        gender = value.toString();
                      });
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(),
                  child: RadioListTile(
                    value: "Female",
                    title: Text('Female',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 18)),
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value.toString();
                      });
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(),
                  child: RadioListTile(
                    value: 'Other',
                    groupValue: gender,
                    title: Text('Other',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 18)),
                    onChanged: (value) {
                      setState(() {
                        gender = value.toString();
                      });
                    },
                  ),
                ),
              ],
            ),
            Column(
              children: [
                SizedBox(
                  width: 400,
                  child: Padding(
                    padding:
                        const EdgeInsets.only(left: 50, right: 50, bottom: 120),
                    child: ElevatedButton(
                      onPressed: () {
                        _saveGender(); // Call function to save gender to Firestore
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                      ),
                      child: const Text(
                        "Next",
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

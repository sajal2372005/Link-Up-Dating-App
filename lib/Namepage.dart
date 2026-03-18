import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'birthdate.dart'; // Import the second page

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(fullname(
    userId: '',
  ));
}

class fullname extends StatefulWidget {
  final String userId;

  fullname({super.key, required this.userId});

  @override
  State<fullname> createState() => _fullnameState();
}

class _fullnameState extends State<fullname> {
  static CustomAlertBox(BuildContext context, String text) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(text),
          );
        });
  }

  Next() async {
    if (name.text.isEmpty) {
      CustomAlertBox(context, 'Enter Your Full Name');
    } else {
      FirebaseFirestore.instance.collection('users').doc(widget.userId).update({
        'name': name.text,
      });

      // Navigate to the next screen and pass the user ID
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              birthdate(userId: widget.userId), // Pass the user ID
        ),
      );
    }
    ;
  }

  TextEditingController name = TextEditingController();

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
                  padding: EdgeInsets.only(top: 60, left: 30),
                  child: Text(
                    "What's Your Full Name",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 20, left: 20, right: 20),
                  child: TextField(
                    controller: name,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    decoration: InputDecoration(
                      label: Text("Enter your full name"),
                      hintText: "Full Name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 20, left: 20),
                  child: Text(
                    "This is how it'll appear on your profile",
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    "Can't change it later",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 40, right: 40, bottom: 120),
                  child: SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent),
                      onPressed: () async {
                        // Create a new user record
                        Next();
                      },
                      child: Text(
                        "Next",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            color: Colors.black),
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

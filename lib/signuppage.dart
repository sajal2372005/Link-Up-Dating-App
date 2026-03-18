import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dattingapp/Namepage.dart';
import 'package:dattingapp/loginpage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  static CustomAlertBox(BuildContext context, String text) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(text),
          );
        });
  }

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController conformpasswordController = TextEditingController();

  bool _isValidEmail(String email) {
    String emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    RegExp regex = RegExp(emailRegex);
    return regex.hasMatch(email);
  }

  Future<void> signUp() async {
    if (passwordController.text != conformpasswordController.text) {
      await CustomAlertBox(context, 'Passwords do not match');
      return;
    }

    if (emailController.text.isEmpty) {
      await CustomAlertBox(context, 'Please write an email');
      return;
    }
    if (!_isValidEmail(emailController.text)){
      await CustomAlertBox(context, 'invalid  Email');

    }

    if (passwordController.text.isEmpty) {
      await CustomAlertBox(context, 'Please write a password');
      return;
    }

    if (conformpasswordController.text.isEmpty) {
      await CustomAlertBox(context, 'Please write in confirm password');
      return;
    }

    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      CollectionReference collRef =
          FirebaseFirestore.instance.collection('users');
      DocumentReference docRef = await collRef.add({
        'userId': userCredential.user!.uid,
      });
      // Navigate to the home page after successful signup
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => fullname(userId: docRef.id)),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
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
      )),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
              padding: EdgeInsets.only(bottom: 30),
              child: Text(
                'Sign Up',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              )),
          Padding(
            padding: EdgeInsets.only(left: 30, right: 30, bottom: 10),
            child: TextField(
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 30, right: 30, top: 10),
            child: TextField(
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 30, right: 30, top: 20),
            child: TextField(
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              controller: conformpasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Confirm Password',
                hintText: 'Enter Password',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 30, left: 60, right: 60),
            child: SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent),
                onPressed: signUp,
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(),
                child: Text('Already have an Account!?',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w400)),
              ),
              Padding(
                padding: EdgeInsets.only(),
                child: TextButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => loginpage()));
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    ));
  }
}

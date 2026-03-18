import 'package:dattingapp/homepage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:dattingapp/signuppage.dart';

class loginpage extends StatefulWidget {
  const loginpage({Key? key});

  @override
  State<loginpage> createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
  static CustomAlertBox(BuildContext context, String text) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(text),
          );
        });
  }

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  User? user;
  String? correctemail;

  @override
  void initState() {
    super.initState();
    user = FirebaseAuth.instance.currentUser;
    correctemail = user?.email;
  }

  logIn() async {
    if (email.text.isEmpty || password.text.isEmpty) {
      await CustomAlertBox(context, 'Please enter Email and Password');
      return;
    }

    try {
      // Check if there is a current user and if their email matches the entered email
      UserCredential user =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text,
        password: password.text,
      );
      if (user.user != null) {
        // Navigate to the home page after successful login
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => home(
                    userId: '',
                  )),
        );
      }
    } catch (e) {
      // Handle login failure
      print('Login failed: $e');
      // Show appropriate error message
      await CustomAlertBox(context, 'Login failed: $e');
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
              'Login',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: TextField(
              controller: email,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "Enter Email",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.email),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: TextField(
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              controller: password,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Enter Password",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.lock),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 60, right: 60, top: 30),
            child: SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: logIn, // Call logIn method with parentheses
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent),
                child: Text(
                  'Login',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'If not registered then',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
              ),
              TextButton(
                onPressed: () {
                  // Handle registration navigation here
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => SignupPage()));
                },
                child: Text(
                  'Register',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
                ),
              ),
            ],
          ),
        ],
      ),
    ));
  }
}

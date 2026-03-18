import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dattingapp/Namepage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({Key? key}) : super(key: key);

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {



  User? currentUser;
  String name = "";
  String gender = "";
  String birthdate = "";
  String birthmonth = "";
  String birthyear = "";
  String imageURL = "";
  String lookingfor = "";

  @override
  void initState() {
    fetchCurrentUser();
    super.initState();
  }

  Future<void> fetchCurrentUser() async {
    currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      QuerySnapshot<Map<String, dynamic>> docs = await FirebaseFirestore.instance
          .collection("users")
          .where("userId", isEqualTo: currentUser!.uid)
          .get();

      if (docs.docs.isNotEmpty) {
        setState(() {
          name = docs.docs.first.get('name') ?? '';
          gender = docs.docs.first.get('gender') ?? '';
          birthdate = docs.docs.first.get('birth-date') ?? '';
          birthmonth = docs.docs.first.get('birth-month') ?? '';
          birthyear = docs.docs.first.get('birth-year') ?? '';
          lookingfor = docs.docs.first.get('Looking For') ?? '';
          imageURL = docs.docs.first.get('imageURL') ?? '';
        });
      }
    }
  }

  Widget buildUserProfile() {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assests/datting app background 11.jpeg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Container(
              color: Colors.black54,
            ),
            Container(
              color: Colors.black54,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(padding: EdgeInsets.only(top: 45,left: 15),
                  child: IconButton(
                    onPressed: (){
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back,color: Colors.white,size: 30,),
                  ),
                ),
                Padding(padding: EdgeInsets.only(top: 50,left: 15),
                  child: Text('Personal Profile',style: TextStyle(fontSize: 25,color: Colors.white,fontWeight: FontWeight.w500),),
                )
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 100),
                  child: Container(
                    width: 190, // Adjust according to your requirement
                    height: 190, // Adjust according to your requirement
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.pinkAccent, // Change the border color here
                        width: 7, // Change the border width here
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 110,
                      backgroundImage: NetworkImage(imageURL),
                      backgroundColor: Colors.white,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                Padding(padding: EdgeInsets.only(top: 30),
                  child: Text('Name:- ',style: TextStyle(fontSize: 25,fontWeight: FontWeight.w700,color: Colors.white),)
                ),
                Padding(
                  padding: EdgeInsets.only(top: 30,left: 15),
                  child: Text(name,
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700, color: Colors.white, shadows: [
                        Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0)),
                      ])),
                ),]
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(padding: EdgeInsets.only(top: 20),
                      child: Text('Gender:- ',style: TextStyle(fontWeight: FontWeight.w300,fontSize: 26,color: Colors.white),)
                    ),
                    Padding(
                        padding: EdgeInsets.only( top: 20,left: 15),
                        child: Text(gender,
                            style: TextStyle(
                                fontWeight: FontWeight.w300,
                                fontSize: 26,
                                color: Colors.white,
                                shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))]))),
                    Padding(
                        padding: EdgeInsets.only( top: 20),
                        child: _gender()),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                        padding: EdgeInsets.only( top: 20),
                        child: Text('Birth-date:- ',
                            style: TextStyle(
                                fontWeight: FontWeight.w300,
                                fontSize: 26,
                                color: Colors.white,
                                shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))]))),
                    Padding(
                        padding: EdgeInsets.only(top: 20,left: 15),
                        child: Row(
                          children: [
                            Text(birthdate,
                                style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 26,
                                    color: Colors.white,
                                    shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))])),
                            Text(' / ',
                                style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 22,
                                    color: Colors.white,
                                    shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))])),
                            Text(birthmonth,
                                style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 26,
                                    color: Colors.white,
                                    shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))])),
                            Text(' / ',
                                style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 22,
                                    color: Colors.white,
                                    shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))])),
                            Text(birthyear,
                                style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 26,
                                    color: Colors.white,
                                    shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))]))
                          ],
                        ))
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(top: 20,left: 60),
                        child: Text('Looking For:-',
                            style: TextStyle(
                                fontWeight: FontWeight.w300,
                                fontSize: 26,
                                color: Colors.white,
                                shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))]))),

                  ],
                ),
                Padding(
                    padding: EdgeInsets.only(top: 20),
                    child: Text(lookingfor,
                        style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 26,
                            color: Colors.white,
                            shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))]))),
                Padding(padding: EdgeInsets.only(top: 150),
                  child: Text(''),
                )

              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _gender() {
    if (gender == "Male") {
      return Icon(Icons.male, color: Colors.blue, size: 30, shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))]);
    }
    if (gender == "Female") {
      return Icon(Icons.female, color: Colors.pink, size: 30, shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))]);
    } else {
      return Icon(Icons.not_interested, color: CupertinoColors.systemPurple, size: 30, shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return currentUser != null ? buildUserProfile() : CircularProgressIndicator();
  }
}

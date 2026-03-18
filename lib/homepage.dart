import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dattingapp/chatbox.dart';
import 'package:dattingapp/loginpage.dart';
import 'package:dattingapp/profilepage.dart';
import 'package:dattingapp/search.dart';
import 'package:dattingapp/userprofile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class home extends StatefulWidget {
  final String userId;

  home({Key? key, required this.userId}) : super(key: key);

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  List<Map<String, dynamic>> userList = [];
  List<Map<String, dynamic>> filterSearch = [];
  TextEditingController search = TextEditingController();
  void Logout() {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => loginpage()));
  }

  Future<void> _refreshPage() async {
    await getData();
  }

  List<QueryDocumentSnapshot> list = [];
  Map<int, bool> thumbsUpStates = {};

  @override
  void initState() {
    getData();
    super.initState();
  }

  getData() async {
    User? currentUser = FirebaseAuth.instance.currentUser;
    print(currentUser!.uid);
    QuerySnapshot<Map<String, dynamic>> docs = await FirebaseFirestore.instance
        .collection("users")
        .where("userId", isNotEqualTo: currentUser.uid)
        .get();
    list = docs.docs;
    list.shuffle();
    thumbsUpStates.clear(); // Clear the thumbs up states when data is refreshed
    setState(() {});
    print(list.length);
  }

  // Function to calculate age from birthdate
  int calculateAge(String birthDate) {
    try {
      if (birthDate.isEmpty) {
        return 0; // Return a default age or handle the error as per your requirement
      }

      List<String> dateParts = birthDate.split('-');
      int year = int.parse(dateParts[0]);
      int month = int.parse(dateParts[1]);
      int day = int.parse(dateParts[2]);

      DateTime today = DateTime.now();
      DateTime dob = DateTime(year, month, day);

      int age = today.year - dob.year;
      if (today.month < dob.month ||
          (today.month == dob.month && today.day < dob.day)) {
        age--;
      }
      return age;
    } catch (e) {
      print("Error calculating age: $e");
      return 0; // Return a default age or handle the error as per your requirement
    }
  }

  void serach() {
    String query = search.text.toLowerCase();
    setState(() {
      filterSearch = userList.where((user) {
        String name = user['name'].toLowerCase();
        return name.contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
              decoration: BoxDecoration(color: Colors.black54),
            ),
            Container(
              decoration: BoxDecoration(color: Colors.black54),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 30, top: 60),
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assests/datting333.png'),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 60, left: 30),
                          child: Text(
                            'Dating App',
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              shadows: [
                                Shadow(
                                  color: Colors.black,
                                  blurRadius: 1.2,
                                  offset: Offset(1.2, 1.2),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 60),
                      child: Container(
                        width: double.infinity,
                        height: 550,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: List.generate(list.length, (index) {
                            String birthDate = list[index]
                                .data()
                                .toString()
                                .contains("birth-year")
                                ? list[index]["birth-year"] +
                                '-' +
                                list[index]["birth-month"] +
                                '-' +
                                list[index]["birth-date"]
                                : "";
                            print("Birthdate: $birthDate");
                            int age = calculateAge(birthDate);
                            return Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Stack(
                                children: [
                                  Container(
                                    width: 350,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.all(Radius.circular(40)),
                                      image: DecorationImage(
                                        image: NetworkImage(list[index]
                                            .data()
                                            .toString()
                                            .contains("imageURL")
                                            ? list[index]["imageURL"]
                                            : ""),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                    EdgeInsets.only(top: 430, left: 30),
                                    child: Text(
                                      list[index]
                                          .data()
                                          .toString()
                                          .contains("name")
                                          ? list[index]["name"]
                                          : "",
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 3.0,
                                            offset: Offset(3.0, 3.0),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                    EdgeInsets.only(top: 460, left: 30),
                                    child: Text(
                                      list[index]
                                          .data()
                                          .toString()
                                          .contains('gender')
                                          ? list[index]['gender']
                                          : "",
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 3.0,
                                            offset: Offset(3.0, 3.0),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                    EdgeInsets.only(top: 490, left: 30),
                                    child: Text(
                                      age.toString(),
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 3.0,
                                            offset: Offset(3.0, 3.0),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                    EdgeInsets.only(top: 370, left: 295),
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          // Toggle the thumbs up state for the current index
                                          thumbsUpStates[index] =
                                          !(thumbsUpStates[index] ?? false);
                                        });
                                      },
                                      child: Icon(
                                        Icons.thumb_up,
                                        size: 30,
                                        color: thumbsUpStates[index] ?? false
                                            ? Colors.blue
                                            : Colors.white,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 3.0,
                                            offset: Offset(3.0, 3.0),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                    EdgeInsets.only(top: 420, left: 285),
                                    child: IconButton(
                                      onPressed: () {
                                        String name = list[index]
                                            .data()
                                            .toString()
                                            .contains("name")
                                            ? list[index]["name"]
                                            : "";
                                        String userId = list[index]
                                            .data()
                                            .toString()
                                            .contains("userId")
                                            ? list[index]["userId"]
                                            : "";
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => chatbox(
                                              userId: widget.userId,
                                              username: name,
                                              receiverUserId: userId,
                                            ),
                                          ),
                                        );
                                      },
                                      icon: Icon(
                                        Icons.chat,
                                        color: Colors.white,
                                        size: 30,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 3.0,
                                            offset: Offset(3.0, 3.0),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                    EdgeInsets.only(top: 470, left: 285),
                                    child: IconButton(
                                      onPressed: () {
                                        String image = list.isNotEmpty &&
                                            list[index]
                                                .data()
                                                .toString()
                                                .contains('imageURL')
                                            ? list[index]['imageURL']
                                            : "";
                                        String name = list.isNotEmpty &&
                                            list[index]
                                                .data()
                                                .toString()
                                                .contains('name')
                                            ? list[index]['name']
                                            : "";
                                        String gender = list.isNotEmpty &&
                                            list[index]
                                                .data()
                                                .toString()
                                                .contains('gender')
                                            ? list[index]['gender']
                                            : "";
                                        String birthdate = list.isNotEmpty &&
                                            list[index]
                                                .data()
                                                .toString()
                                                .contains('birth-date')
                                            ? list[index]['birth-date']
                                            : "";
                                        String birthmonth = list.isNotEmpty &&
                                            list[index]
                                                .data()
                                                .toString()
                                                .contains('birth-month')
                                            ? list[index]['birth-month']
                                            : "";
                                        String birthyear = list.isNotEmpty &&
                                            list[index]
                                                .data()
                                                .toString()
                                                .contains('birth-year')
                                            ? list[index]['birth-year']
                                            : "";
                                        String lookingfor = list.isNotEmpty &&
                                            list[index]
                                                .data()
                                                .toString()
                                                .contains('Looking For')
                                            ? list[index]['Looking For']
                                            : "";
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => profilepage(
                                              userId: widget.userId,
                                              image: image,
                                              name: name,
                                              gender: gender,
                                              birthdate: birthdate,
                                              birthmonth: birthmonth,
                                              birthyear: birthyear,
                                              lookingfor: lookingfor,
                                            ),
                                          ),
                                        );
                                      },
                                      icon: Icon(
                                        Icons.person_pin_sharp,
                                        color: Colors.white,
                                        size: 30,
                                        shadows: [
                                          Shadow(
                                            color: Colors.black,
                                            blurRadius: 3.0,
                                            offset: Offset(3.0, 3.0),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 14),
                      child: Container(
                        width: double.infinity,
                        height: 50,
                        color: Colors.black26,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              onPressed: _refreshPage,
                              icon: Icon(Icons.home, size: 33, shadows: [
                                Shadow(
                                  color: Colors.black,
                                  blurRadius: 3.0,
                                  offset: Offset(3.0, 3.0),
                                ),
                              ]),
                              color: Colors.white,
                            ),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SearchScreen(
                                      userId: widget.userId,
                                    ),
                                  ),
                                );
                              },
                              icon: Icon(Icons.search, size: 33, shadows: [
                                Shadow(
                                  color: Colors.black,
                                  blurRadius: 3.0,
                                  offset: Offset(3.0, 3.0),
                                ),
                              ]),
                              color: Colors.white,
                            ),
                            IconButton(
                              onPressed: Logout,
                              icon: Icon(Icons.logout, size: 33, shadows: [
                                Shadow(
                                  color: Colors.black,
                                  blurRadius: 3.0,
                                  offset: Offset(3.0, 3.0),
                                ),
                              ]),
                              color: Colors.white,
                            ),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => UserProfile(),
                                  ),
                                );
                              },
                              icon: Icon(Icons.person, color: Colors.white, size: 33, shadows: [
                                Shadow(
                                  color: Colors.black,
                                  blurRadius: 3.0,
                                  offset: Offset(3.0, 3.0),
                                ),
                              ]),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

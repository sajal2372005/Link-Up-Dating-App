// Second Page (birthdate.dart)
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'gender.dart'; // Assuming you have a third page

class birthdate extends StatefulWidget {
  final String userId;

  birthdate({required this.userId});

  @override
  State<birthdate> createState() => _birthdateState();
}

class _birthdateState extends State<birthdate> {
  static CustomAlertBox(BuildContext context, String text) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(text),
          );
        });
  }

  TextEditingController date = TextEditingController();
  TextEditingController month = TextEditingController();
  TextEditingController year = TextEditingController();

  Next() async {
    if (date.text.isEmpty || month.text.isEmpty || year.text.isEmpty) {
      CustomAlertBox(context, 'Write your Birth-date');
    } else if (int.tryParse(month.text) == null ||
        int.parse(month.text) < 1 ||
        int.parse(month.text) > 12) {
      CustomAlertBox(context, 'Invalid month');
    } else if (int.tryParse(date.text) == null ||
        int.parse(month.text) < 1 ||
        int.parse(month.text) > 12) {
      CustomAlertBox(context, 'Invalid month');
    } else if (int.parse(year.text) > 2006) {
      CustomAlertBox(context, 'your not eligible for this app');
    } else if (int.parse(year.text) < 1925) {
      CustomAlertBox(context, 'Are you a Ghost!?');
    } else if (int.parse(date.text) < 0 || int.parse(date.text) > 31) {
      CustomAlertBox(context, 'Invalid date');
    } else {
      CollectionReference collRef =
          FirebaseFirestore.instance.collection('users');
      collRef.doc(widget.userId).set(
          {
            'birth-date': date.text,
            'birth-month': month.text,
            'birth-year': year.text,
          },
          SetOptions(
              merge: true)); // Merge options to prevent overwriting other data
      // Navigate to the next screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Gender(userId: widget.userId)),
      );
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
                  padding: EdgeInsets.only(top: 60, left: 30, bottom: 45),
                  child: Text(
                    "Your Birth-date?",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 110,
                      height: 80,
                      child: Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: TextField(
                          controller: date,
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 19),
                          maxLength: 2,
                          keyboardType: TextInputType.number,
                          // Set keyboard type to number
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          decoration: InputDecoration(
                            labelText: "Date",
                            hintText: "DD",
                            border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10))),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(),
                      child: SizedBox(
                        width: 95,
                        height: 80,
                        child: Padding(
                          padding: EdgeInsets.only(left: 5),
                          child: TextField(
                            controller: month,
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 19),
                            maxLength: 2,
                            keyboardType: TextInputType.number,
                            // Set keyboard type to number
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            decoration: InputDecoration(
                              labelText: "Month",
                              hintText: "MM",
                              border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(),
                      child: SizedBox(
                        width: 95,
                        height: 80,
                        child: Padding(
                          padding: EdgeInsets.only(left: 5),
                          child: TextField(
                            controller: year,
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 19),
                            maxLength: 4,
                            keyboardType: TextInputType.number,
                            // Set keyboard type to number
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            decoration: InputDecoration(
                              labelText: "Year",
                              hintText: "YYYY",
                              border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(top: 20, left: 20, right: 30),
                  child: Text(
                    'Your profile shows your age, not your birthdate.',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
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
                        // Save birthdate with the same user ID
                        Next();
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent),
                      child: Text(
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

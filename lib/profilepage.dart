import 'package:dattingapp/loginpage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class profilepage extends StatefulWidget {
  final String userId;
  final String image;
  final String name;
  final String gender;
  final String birthdate;
  final String birthmonth;
  final String birthyear;
  final String lookingfor;

  const profilepage({
    Key? key,
    required this.userId,
    required this.image,
    required this.name,
    required this.gender,
    required this.birthdate,
    required this.birthmonth,
    required this.birthyear,
    required this.lookingfor,
  }) : super(key: key);

  @override
  State<profilepage> createState() => _profilepageState();
}

class _profilepageState extends State<profilepage> {
  Widget _gender() {
    if (widget.gender == "Male") {
      return Icon(
        Icons.male,
        color: Colors.blue,
        size: 30,
        shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
      );
    }
    if (widget.gender == "Female") {
      return Icon(
        Icons.female,
        color: Colors.pink,
        size: 30,
        shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
      );
    } else {
      return Icon(
        Icons.not_interested,
        color: CupertinoColors.systemPurple,
        size: 30,
        shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
      );
    }
  }

  void logout() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => loginpage()));
  }

  @override
  Widget build(BuildContext context) {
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(padding: EdgeInsets.only(top: 45,left: 15),
                      child: IconButton(
                        onPressed: (){
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back,color: Colors.white,size: 30,),
                      ),
                    ),
                    Padding(padding: EdgeInsets.only(top: 50,left: 20),
                      child: Text("Profile",style: TextStyle(fontSize: 25,color: Colors.white,fontWeight: FontWeight.w500),),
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
                      backgroundImage: NetworkImage(widget.image),
                      backgroundColor: Colors.white,
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: Text(
                        'Name:- ',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only( top: 40,left: 15),
                      child: Text(
                        widget.name,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                        ),
                      ),
                    ),

                  ],
                ),


                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(padding: EdgeInsets.only(top: 20),
                      child: Text("Gender:- ",style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 26,
                        color: Colors.white,
                        shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                      ),)
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 20,left: 15),
                      child: Text(
                        widget.gender,
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 26,
                          color: Colors.white,
                          shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: _gender(),
                    ),

                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 20,),
                      child: Text(
                        'Birth-Date:- ',
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 26,
                          color: Colors.white,
                          shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 20,left: 15),
                      child: Row(
                        children: [
                          Text(
                            widget.birthdate,
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 26,
                              color: Colors.white,
                              shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                            ),
                          ),
                          Text(
                            ' / ',
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 22,
                              color: Colors.white,
                              shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                            ),
                          ),
                          Text(
                            widget.birthmonth,
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 26,
                              color: Colors.white,
                              shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                            ),
                          ),
                          Text(
                            ' / ',
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 22,
                              color: Colors.white,
                              shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                            ),
                          ),
                          Text(
                            widget.birthyear,
                            style: TextStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 26,
                              color: Colors.white,
                              shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
                Row(

                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 20,left: 80),
                      child: Text(
                        'Looking For:-',
                        style: TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 26,
                          color: Colors.white,
                          shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Text(
                    widget.lookingfor,
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 26,
                      color: Colors.white,
                      shadows: [Shadow(color: Colors.black, blurRadius: 2.0, offset: Offset(2.0, 2.0))],
                    ),
                  ),
                ),
                Padding(padding: EdgeInsets.only(top: 150),
                  child: Text('')
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

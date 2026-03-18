import 'package:dattingapp/homepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin
{
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    Future.delayed(Duration(seconds: 5),(){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>home(userId: '')));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
        colors: [Colors.pink[400] ?? Colors.pink, Colors.black],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft
        ),


      ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Padding(padding: EdgeInsets.only(),
              child: Image(image: AssetImage('assests/datting333.png'),width: 200,height: 200)
            ),

          ],
        ),
      ),
    );
  }
}

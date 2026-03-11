import 'package:flutter/material.dart';
import 'package:thai_hotline_app/view/home_ui%20.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeUi(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(
           height: 120,
            ),
            Image.asset(
              "assets/images/01.png",
              width: 150,
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              'THAI HOTLINE APP',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 30,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Text(
              'สายด่วน',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            )

           ],
        ),
       
        ),
     
    );
  }
}
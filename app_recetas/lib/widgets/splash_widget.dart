

import 'dart:async';

import 'package:flutter/material.dart';

class SplashWidget extends StatefulWidget{
  const SplashWidget({super.key});

  @override
  State<SplashWidget> createState() => _SplashWidgetState();
}

class _SplashWidgetState extends State<SplashWidget> {
  int temp = 3;
  @override
  void initState(){
    super.initState();
    Timer.periodic(Duration(seconds: 1), (timer) {
      if(temp==0){
        timer.cancel();
        Navigator.pushReplacementNamed(context, '/home');
      }else{
        setState(() {
          temp--;
        });
      }
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image: AssetImage('assets/logo.png')),
            SizedBox(
              height: 30,
            ),
            CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}
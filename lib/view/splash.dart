import 'dart:async';

import 'package:flutter/material.dart';
import 'package:library_new_project/view/bottam_bar.dart';
import 'package:library_new_project/view/register_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  Future<bool> loginstate() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("login") ?? false;
  }

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () async{
      final islogin = await loginstate();
      // ignore: unrelated_type_equality_checks
      if (islogin == true) {
        Navigator.pushReplacement(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (context) => Bottambar()),
        );
      } else {
        Navigator.pushReplacement(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (context) => RegisterScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Image(image: AssetImage("assets/Screenshot 2025-12-18 144632.png"),fit: BoxFit.cover,)
      ),
    );
  }
}

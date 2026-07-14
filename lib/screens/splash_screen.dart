import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:aas_paas/screens/home_screen.dart';
import 'package:aas_paas/screens/lang_screen.dart';
import 'package:aas_paas/theme/app_theme.dart';
import 'package:flutter/material.dart';

class Sp_screen extends StatefulWidget {
  const Sp_screen({super.key});

  @override
  State<Sp_screen> createState() => _Sp_screenState();
}

class _Sp_screenState extends State<Sp_screen> {
  // for timer
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () async {
      User? currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => L_screen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkGreen,
      body: Stack(
        children: [
          Positioned(top: -60, right: -40, child: circle(230)),
          Positioned(bottom: 80, left: -30, child: circle(140)),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 70,
                  backgroundColor: AppColors.lightGreen,
                  child: Text(
                    'A',
                    style: TextStyle(
                      color: AppColors.darkGreen,
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  'Aas-Paas',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 44,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Your Neighbourhood, Delivered',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.offWhite.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget circle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.offWhite.withOpacity(0.09),
      ),
    );
  }
}

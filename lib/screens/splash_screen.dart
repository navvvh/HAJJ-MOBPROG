import 'dart:async';
import '../widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    getIsLogin();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void getIsLogin() {
    Timer(
      const Duration(seconds: 4),
      () => Navigator.popAndPushNamed(context, '/login'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(30.w),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/Hajjima.png',
              width: 500.w,
            ),
            SizedBox(
              height: 80.h,
            ),
            RotationTransition(
              turns: _controller,
              child: Icon(
                Icons.star_rounded,
                color: FB_DARK_PRIMARY,
                size: 60.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nomou/Screens/Auth/login.dart';
import 'dart:async';

import '../const/colors.dart';
import '../const/functions.dart';
import 'Company/company_main_screen.dart';
import 'Students/student_main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // late AnimationController _colorController;
  late AnimationController _logoController;
  late AnimationController _slideController;
  late AnimationController _textController;

  late Animation<Color?> _backgroundColor;
  late Animation<double> _logoScale;
  late Animation<Offset> _logoSlide;
  late Animation<double> _textFade;

  // final List<Color> _colors = [
  //   const Color(0xFFD1D3C7),
  //   const Color(0xFF2E1D13),
  //   const Color(0xFF6B5645),
  //   const Color(0xFF495309),
  //   const Color(0xFFB9BE89),
  // ];

  @override
  void initState() {
    super.initState();

    // حركة الخلفية
    // _colorController =
    //     AnimationController(vsync: this, duration: const Duration(seconds: 3));

    // _backgroundColor = TweenSequence<Color?>([
    //   for (int i = 0; i < _colors.length - 1; i++)
    //     TweenSequenceItem(
    //       tween: ColorTween(begin: _colors[i], end: _colors[i + 1]),
    //       weight: 1,
    //     ),
    // ]).animate(CurvedAnimation(parent: _colorController, curve: Curves.easeInOut));

    // _colorController.forward();

    // تكبير الشعار
    _logoController =
        AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _logoScale = Tween<double>(begin: 0.7, end: 1.2)
        .animate(CurvedAnimation(parent: _logoController, curve: Curves.easeOut));
    _logoController.forward();

    // تحريك الشعار لليسار
    _slideController =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _logoSlide = Tween<Offset>(begin: Offset(0.3,0), end: const Offset(-0.1, 0))
        .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeInOut));

    // ظهور النص
    _textController =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _textFade = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _textController, curve: Curves.easeIn));

    // توقيت الحركات
    Future.delayed(const Duration(seconds: 3), () {
      _slideController.forward();
    });

    Future.delayed(const Duration(seconds: 4), () {
      _textController.forward();
    });


    Future.delayed(const Duration(seconds: 6), () {
      bool rememberMe=box.read('rememberMe')??false;
      var userData=box.read('user');
      if(rememberMe){
        if (userData['type'] == "student") {
          Get.offAll(() => const MainStdScreen());
        } else {
          Get.offAll(() => const MainCompanyScreen());
        }
      }else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
      }
    });
  }

  @override
  void dispose() {
    // _colorController.dispose();
    _logoController.dispose();
    _slideController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // backgroundColor: _backgroundColor.value,
        backgroundColor: Colors.white,
        body: Center(
          child: SlideTransition(
            position: _logoSlide,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                FadeTransition(
                  opacity: _textFade,
                  child:  Text(
                    "Gheras  ",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: TypographyColor.logoTitle
                    ),
                  ),
                ),
                // const SizedBox(width: 8),
                ScaleTransition(
                  scale: _logoScale,
                  child: Container(
                    width: 62,
                    height: 62,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/logo_icon.png',
                        // width: 100,
                        // height: 100,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'bottom_nav_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late Animation<Offset> _slideFromBottom;
  late Animation<Offset> _slideFromSide;

  @override
  void initState() {
    super.initState();

    _controller1 = AnimationController(vsync: this, duration: const Duration(seconds: 2))..forward();
    _slideFromBottom = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller1, curve: Curves.easeOut));

    _controller2 = AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _slideFromSide = Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller2, curve: Curves.easeOut));

    _controller1.addStatusListener((status) {
      if (status == AnimationStatus.completed) _controller2.forward();
    });

    // بعد 5 ثواني نروح للهوم
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BottomNavBar()),
      );
    });
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SlideTransition(
                  position: _slideFromBottom,
                  child: Image.asset('assets/images/splash2.jpeg', height: 300),
                ),
                SlideTransition(
                  position: _slideFromSide,
                  child: Image.asset('assets/images/splash3-removebg-preview.png',
                      height: 300),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // نص اللوجو مع Hero
            const Material(
              color: Colors.transparent,
              child: SizedBox(
                height: 44, // لضبط الارتفاع أثناء الطيران
                child: _ColorizedTitle(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// فصلت ويدجت العنوان عشان تبقى نظيفة
class _ColorizedTitle extends StatelessWidget {
  const _ColorizedTitle();

  @override
  Widget build(BuildContext context) {
    return AnimatedTextKit(
      totalRepeatCount: 1,
      animatedTexts: [
        ColorizeAnimatedText(
          'TRUCKBITE',
          textStyle: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
          colors: const [
            Color(0xfff6cd21), // أصفر
            Color(0xFF000102),
            Color(0xFF05131F),
            Color(0xFF030B13),
          ],
          speed: Duration(milliseconds: 450),
        ),
      ],
      isRepeatingAnimation: false,
    );
  }
}

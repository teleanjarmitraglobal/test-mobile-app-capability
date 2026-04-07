import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:teleanjar/apps/screens/dashboard/dashboard_screen.dart';
import 'package:teleanjar/apps/screens/login/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2), // durasi animasi lebih panjang
    );

    _scaleAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _controller.forward();

    // pindah ke login setelah animasi selesai
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(seconds: 2), () async {
          await _handleNormalNavigate();
        });
      }
    });
  }

  Future<void> _handleNormalNavigate() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int navigate = prefs.getInt('navigate') ?? 0;

    // kalau app dibuka dari deeplink, biar nanti di-handle oleh initDeepLinks

    if (navigate == 0) {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    } else if (navigate == 1) {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    } else {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    final isIpad = (size >= 600);

    if (Platform.isAndroid) {
      ScreenUtil.init(context, designSize: const Size(440, 956));
    } else if (isIpad) {
      ScreenUtil.init(context, designSize: const Size(1024, 1366));
    } else {
      ScreenUtil.init(context, designSize: const Size(440, 956));
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: ScaleTransition(
              scale: _scaleAnim,
              child: Image.asset(
                "assets/images/logo.png",
                width: 1.sw,
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
          Center(child: RefreshProgressIndicator()),
        ],
      ),
    );
  }
}

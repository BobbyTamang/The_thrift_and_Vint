import 'package:flutter/material.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  double _opacity = 0; // 0 = invisible, 1 = fully visible

  @override
  void initState() {
    super.initState();

    // Start the fade-in right after the page appears.
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) setState(() => _opacity = 1);
    });

    // After 3 seconds, go to the onboarding page.
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, Routes.onboarding);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedOpacity(
          opacity: _opacity,
          duration: const Duration(milliseconds: 1200),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 70,
                backgroundColor: AppColors.field,
                child: Icon(
                  Icons.checkroom_rounded,
                  size: 72,
                  color: AppColors.orange,
                ),
              ),
              SizedBox(height: 32),
              BrandTitle(size: 34),
              SizedBox(height: 10),
              Text(
                'GOOD FINDS. SMALLER FOOTPRINT.',
                style: TextStyle(
                  color: AppColors.rust,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(height: 40),
              CircularProgressIndicator(color: AppColors.orange),
            ],
          ),
        ),
      ),
    );
  }
}
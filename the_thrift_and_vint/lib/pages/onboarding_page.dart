import 'package:flutter/material.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

// Each slide has an icon, a title and a short text.
// Add or remove items here to change the number of pages.
const slides = [
  (Icons.checkroom_rounded, 'Discover pre-loved finds',
      'Browse vintage and thrifted pieces from sellers you can trust.'),
  (Icons.sell_outlined, 'Sell what you no longer wear',
      'List an item in minutes and give your clothes a second life.'),
  (Icons.eco_outlined, 'Join the circle',
      'Good finds. Smaller footprint. Create your account today.'),
];

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0; // which slide we are on

  bool get _isLast => _page == slides.length - 1;

  void _goToLogin() => Navigator.pushReplacementNamed(context, Routes.login);

  void _next() {
    if (_isLast) {
      _goToLogin();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top: Skip button
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _goToLogin,
                child: const Text('Skip',
                    style: TextStyle(color: AppColors.rust)),
              ),
            ),

            // Middle: the slides
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: slides.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (_, i) {
                  final (icon, title, text) = slides[i];
                  return Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 90,
                          backgroundColor: AppColors.field,
                          child: Icon(icon, size: 90, color: AppColors.orange),
                        ),
                        const SizedBox(height: 40),
                        Text(title,
                            textAlign: TextAlign.center,
                            style: AppTheme.brand(size: 28)),
                        const SizedBox(height: 12),
                        Text(text,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < slides.length; i++)
                  Container(
                    margin: const EdgeInsets.all(4),
                    width: i == _page ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page ? AppColors.orange : AppColors.divider,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),

            // Bottom: Back + Next buttons
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  if (_page > 0) ...[
                    OutlinedButton(
                      onPressed: () => _controller.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      ),
                      child: const Text('Back'),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: PrimaryButton(
                      label: _isLast ? 'Get started →' : 'Next →',
                      onPressed: _next,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
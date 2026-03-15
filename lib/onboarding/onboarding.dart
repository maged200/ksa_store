import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:ksa_store/common/theme.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: AppColors.transparent,
      pages: [
        PageViewModel(
          titleWidget: const SizedBox.shrink(),
          backgroundImage: 'assets/image/firstonbording.png',

          bodyWidget: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Shop now with S/ympl.',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Buy from your favorite brands\n& pay later at 0% interest 0 Fees',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),

          decoration: const PageDecoration(
            imageFlex: 3,
            bodyFlex: 2,
            pageColor: AppColors.transparent,
            contentMargin: EdgeInsets.symmetric(horizontal: 24),
          ),
        ),
        PageViewModel(
          titleWidget: const SizedBox.shrink(),
          bodyWidget: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Fast & Secure Payments',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enjoy seamless checkout and\nsecure transactions every time.',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),
          image: Image.asset(
            'assets/image/secondonboarding.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: 400,
          ),
          decoration: const PageDecoration(
            imageFlex: 3,
            bodyFlex: 2,
            pageColor: Colors.black,
            contentMargin: EdgeInsets.symmetric(horizontal: 24),
          ),
        ),
        PageViewModel(
          titleWidget: const SizedBox.shrink(),
          bodyWidget: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Track Your Orders',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Stay updated with real-time\norder tracking and notifications.',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),
          image: Image.asset(
            'assets/image/thirdonboarding.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: 400,
          ),
          decoration: const PageDecoration(
            imageFlex: 3,
            bodyFlex: 2,
            pageColor: Colors.black,
            contentMargin: EdgeInsets.symmetric(horizontal: 24),
          ),
        ),
      ],
      showSkipButton: false,
      // skip: const Text(
      //   'Skip',
      //   style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      // ),
      // next: const Icon(Icons.arrow_forward, color: Colors.white),
      done: const Text(
        'Done',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      controlsPosition: const Position(
        bottom: null,
        right: 16,
        left: 16,
        top: 10,
      ),
      next: const Icon(Icons.arrow_forward, color: Colors.white),

      dotsDecorator: DotsDecorator(
        spacing: const EdgeInsets.symmetric(horizontal: 4),
        activeColor: const Color(0xFFF94A6A),
        color: Colors.white,
        size: const Size(100, 10),
        activeSize: const Size(100, 10),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      onDone: () {
        // Navigate to login or home
        Navigator.pushReplacementNamed(context, '/login');
      },
      // onSkip: () {
      //   Navigator.pushReplacementNamed(context, '/login');
      // },
    );
  }
}

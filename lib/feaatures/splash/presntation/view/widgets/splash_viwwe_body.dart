import 'package:bookly_app/consts.dart';
import 'package:bookly_app/core/utilze/assets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashViweBody extends StatefulWidget {
  const SplashViweBody({super.key});

  @override
  State<SplashViweBody> createState() => _SplashViweBodyState();
}

class _SplashViweBodyState extends State<SplashViweBody>
    with SingleTickerProviderStateMixin {
  bool _animate = false;
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // zoom animation
    initAnimation();

    // Navigate to next page after 2 seconds
    navigetToHomePage();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedSlide(
            offset: _animate ? Offset.zero : const Offset(0, -1),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOut,
            child: AnimatedOpacity(
              opacity: _animate ? 1 : 0,
              duration: const Duration(milliseconds: 900),
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Image.asset(AssetsData.logo),
              ),
            ),
          ),
          const SizedBox(height: 20),
          AnimatedSlide(
            offset: _animate ? Offset.zero : const Offset(0, 1),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            child: AnimatedOpacity(
              opacity: _animate ? 1 : 0,
              duration: const Duration(milliseconds: 800),
              child: const Text(
                'Enjoy your reading',
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void navigetToHomePage() {
    Future.delayed(const Duration(seconds: 2), () {
      GoRouter.of(context).push(kHomeScreenRouteName);
    });
  }

  void initAnimation() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _animate = true;
      });
      _controller.forward();
    });
  }
}

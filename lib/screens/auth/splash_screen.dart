import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/auth_provider.dart';

import '../../widgets/layout/gradient_background.dart';
import '../../widgets/layout/app_logo.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

import 'login_screen.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late final AnimationController _controller;

  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _controller.forward();

    _initialize();
  }

  Future<void> _initialize() async {

    await Future.delayed(
      const Duration(seconds: 2),
    );

    if (!mounted) return;

    final auth =
        context.read<AuthProvider>();

    final loggedIn =
        await auth.isLoggedIn();

    if (loggedIn) {

      await auth.loadUser();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const HomeScreen(),
        ),
      );
    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const LoginScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: GradientBackground(

        child: Center(

          child: ScaleTransition(

            scale: _animation,

            child: Column(

              mainAxisAlignment:
                  MainAxisAlignment.center,

              children: [

                const AppLogo(
                  logoSize: 110,
                ),

                AppSpacing.h32,

                Text(
                  "Creator Hub",
                  style: AppTextStyles.displayLarge,
                ),

                AppSpacing.h8,

                Text(
                  "Create • Inspire • Grow",
                  style: AppTextStyles.bodyMedium,
                ),

                AppSpacing.h40,

                const SizedBox(
                  width: 28,
                  height: 28,
                  child:
                      CircularProgressIndicator(
                    strokeWidth: 2.8,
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
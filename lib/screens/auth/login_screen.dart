import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

import '../../widgets/layout/gradient_background.dart';
import '../../widgets/layout/app_logo.dart';

import '../../widgets/cards/glass_card.dart';

import '../../widgets/buttons/primary_button.dart';
import '../../widgets/fields/custom_text_field.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_colors.dart';

import '../home/home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController
      _passwordController =
      TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final auth =
        context.read<AuthProvider>();

    final success = await auth.login(
      email: _emailController.text.trim(),
      password:
          _passwordController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const HomeScreen(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          behavior:
              SnackBarBehavior.floating,
          backgroundColor:
              AppColors.error,
          content: Text(
            auth.error ??
                "Login Failed",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth =
        context.watch<AuthProvider>();

    return Scaffold(
      resizeToAvoidBottomInset: true,

      body: GradientBackground(
        child: SafeArea(
          child: Center(
            child:
                SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 20,
              ),

              child: GlassCard(
                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .stretch,

                    children: [

                      const Center(
                        child: AppLogo(
                          logoSize: 88,
                        ),
                      ),

                      AppSpacing.h28,

                      Text(
                        "Welcome Back 👋",
                        textAlign:
                            TextAlign.center,
                        style:
                            AppTextStyles
                                .displayMedium,
                      ),

                      AppSpacing.h8,

                      Text(
                        "Continue your creator journey.",
                        textAlign:
                            TextAlign.center,
                        style:
                            AppTextStyles
                                .bodyMedium,
                      ),

                      AppSpacing.h32,

                      CustomTextField(
                        controller:
                            _emailController,

                        hintText:
                            "Email Address",

                        keyboardType:
                            TextInputType
                                .emailAddress,

                        prefixIcon:
                            Icons.email_outlined,

                        validator:
                            (value) {
                          if (value ==
                                  null ||
                              value
                                  .trim()
                                  .isEmpty) {
                            return "Email is required";
                          }

                          if (!value
                              .contains(
                                  "@")) {
                            return "Enter a valid email";
                          }

                          return null;
                        },
                      ),

                      AppSpacing.h20,

                      CustomTextField(
                        controller:
                            _passwordController,

                        hintText:
                            "Password",

                        prefixIcon:
                            Icons.lock_outline,

                        isPassword:
                            true,

                        validator:
                            (value) {
                          if (value ==
                                  null ||
                              value
                                  .length <
                                  6) {
                            return "Password must be at least 6 characters";
                          }

                          return null;
                        },
                      ),

                      AppSpacing.h12,
                                            Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Forgot password feature coming soon.",
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            "Forgot Password?",
                          ),
                        ),
                      ),

                      AppSpacing.h8,

                      PrimaryButton(
                        text: "Login",
                        icon: Icons.arrow_forward_rounded,
                        isLoading: auth.isLoading,
                        onPressed: _login,
                      ),

                      AppSpacing.h28,

                      Row(
                        children: const [
                          Expanded(
                            child: Divider(),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.symmetric(
                              horizontal: 14,
                            ),
                            child: Text("OR"),
                          ),
                          Expanded(
                            child: Divider(),
                          ),
                        ],
                      ),

                      AppSpacing.h28,

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Text(
                            "New to Creator Hub?",
                            style: AppTextStyles.bodyMedium,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const RegisterScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              "Create Account",
                            ),
                          ),
                        ],
                      ),

                      AppSpacing.h8,

                      Text(
                        "By continuing you agree to our Terms of Service and Privacy Policy.",
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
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

//import '../home_screen.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {
  final _formKey =
      GlobalKey<FormState>();

  final _nameController =
      TextEditingController();

  final _usernameController =
      TextEditingController();

  final _emailController =
      TextEditingController();

  final _passwordController =
      TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  Future<void> _register() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    final auth =
        context.read<AuthProvider>();

    final success =
        await auth.register(
      name: _nameController.text.trim(),
      username:
          _usernameController.text.trim(),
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
              const LoginScreen(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          backgroundColor:
              AppColors.error,
          behavior:
              SnackBarBehavior.floating,
          content: Text(
            auth.error ??
                "Registration Failed",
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
                          logoSize: 78,
                          showSubtitle: false,
                        ),
                      ),

                      AppSpacing.h24,

                      Text(
                        "Create Account",
                        textAlign:
                            TextAlign.center,
                        style:
                            AppTextStyles
                                .displayMedium,
                      ),

                      AppSpacing.h8,

                      Text(
                        "Join Creator Hub and start creating.",
                        textAlign:
                            TextAlign.center,
                        style:
                            AppTextStyles
                                .bodyMedium,
                      ),

                      AppSpacing.h32,

                      CustomTextField(
                        controller:
                            _nameController,
                        hintText:
                            "Full Name",
                        prefixIcon:
                            Icons.person_outline,
                        validator: (value) {
                          if (value ==
                                  null ||
                              value
                                  .trim()
                                  .isEmpty) {
                            return "Enter your name";
                          }
                          return null;
                        },
                      ),

                      AppSpacing.h20,

                      CustomTextField(
                        controller:
                            _usernameController,
                        hintText:
                            "Username",
                        prefixIcon:
                            Icons.alternate_email,
                        validator: (value) {
                          if (value ==
                                  null ||
                              value
                                  .trim()
                                  .isEmpty) {
                            return "Enter username";
                          }
                          return null;
                        },
                      ),

                      AppSpacing.h20,
                                            CustomTextField(
                        controller: _emailController,
                        hintText: "Email Address",
                        keyboardType:
                            TextInputType.emailAddress,
                        prefixIcon: Icons.email_outlined,
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return "Enter your email";
                          }

                          if (!value.contains("@")) {
                            return "Enter a valid email";
                          }

                          return null;
                        },
                      ),

                      AppSpacing.h20,

                      CustomTextField(
                        controller: _passwordController,
                        hintText: "Password",
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        validator: (value) {
                          if (value == null ||
                              value.length < 6) {
                            return "Password must be at least 6 characters";
                          }

                          return null;
                        },
                      ),

                      AppSpacing.h32,

                      PrimaryButton(
                        text: "Create Account",
                        icon: Icons.person_add_alt_1_rounded,
                        isLoading: auth.isLoading,
                        onPressed: _register,
                      ),

                      AppSpacing.h24,

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [

                          Text(
                            "Already have an account?",
                            style: AppTextStyles.bodyMedium,
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              "Login",
                            ),
                          ),
                        ],
                      ),

                      AppSpacing.h12,

                      Text(
                        "By creating an account you agree to our Terms of Service and Privacy Policy.",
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
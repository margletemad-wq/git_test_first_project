import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../main.dart';
import '../widgets/app_widgets.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BackButtonCircle(),
              const SizedBox(height: 32),
              const Center(child: AroundULogo()),
              const SizedBox(height: 26),
              Center(child: Text('Welcome back', style: Theme.of(context).textTheme.headlineLarge)),
              const SizedBox(height: 8),
              const Center(child: Text('Sign in to continue exploring around you.')),
              const SizedBox(height: 30),
              const AuthTextField(
                label: 'Email or phone',
                hint: 'Enter your email or phone',
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              const AuthTextField(
                label: 'Password',
                hint: 'Enter your password',
                icon: Icons.lock_outline_rounded,
                obscureText: true,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.forgotPassword),
                  child: const Text('Forgot Password?'),
                ),
              ),
              const SizedBox(height: 6),
              PrimaryButton(
                label: 'Sign In',
                onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
              ),
              const SizedBox(height: 18),
              const _OrDivider(),
              const SizedBox(height: 18),
              OutlineButton(
                label: 'Continue with Google',
                icon: Icons.g_mobiledata_rounded,
                onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
              ),
              const SizedBox(height: 26),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    const Text('Don\'t have an account? ', style: TextStyle(color: AppColors.muted, fontSize: 12)),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.signUp),
                      child: const Text('Create Account', style: TextStyle(color: AppColors.primaryDark, fontSize: 12, fontWeight: FontWeight.w800)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('or', style: TextStyle(color: AppColors.muted.withOpacity(.9), fontSize: 12)),
        ),
        const Expanded(child: Divider(color: AppColors.border)),
      ],
    );
  }
}

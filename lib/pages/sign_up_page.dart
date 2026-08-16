import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../main.dart';
import '../widgets/app_widgets.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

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
              const SizedBox(height: 28),
              const Center(child: AroundULogo()),
              const SizedBox(height: 22),
              Center(child: Text('Create account', style: Theme.of(context).textTheme.headlineLarge)),
              const SizedBox(height: 8),
              const Center(child: Text('Join AroundU and discover more nearby.')),
              const SizedBox(height: 25),
              const AuthTextField(
                label: 'Full name',
                hint: 'Enter your full name',
                icon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 13),
              const AuthTextField(
                label: 'Email or phone',
                hint: 'Enter your email or phone',
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 13),
              const AuthTextField(
                label: 'Password',
                hint: 'Min. 8 characters',
                icon: Icons.lock_outline_rounded,
                obscureText: true,
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'Create Account',
                onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
              ),
              const SizedBox(height: 18),
              const _OrDividerSignUp(),
              const SizedBox(height: 18),
              OutlineButton(
                label: 'Continue with Google',
                icon: Icons.g_mobiledata_rounded,
                onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
              ),
              const SizedBox(height: 25),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    const Text('Already have an account? ', style: TextStyle(color: AppColors.muted, fontSize: 12)),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.signIn),
                      child: const Text('Sign In', style: TextStyle(color: AppColors.primaryDark, fontSize: 12, fontWeight: FontWeight.w800)),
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

class _OrDividerSignUp extends StatelessWidget {
  const _OrDividerSignUp();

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

import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../main.dart';
import '../widgets/app_widgets.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  bool codeSent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const BackButtonCircle(),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.signIn),
                    child: const Text('Back to Sign In'),
                  ),
                ],
              ),
              const SizedBox(height: 38),
              const Center(child: AroundULogo()),
              const SizedBox(height: 26),
              Center(child: Text('Reset password', style: Theme.of(context).textTheme.headlineLarge)),
              const SizedBox(height: 9),
              const Center(
                child: Text(
                  'Enter your email or phone and we\'ll send\nyou a code to reset your password.',
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 30),
              const AuthTextField(
                label: 'Email or phone',
                hint: 'Enter your email or phone',
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: codeSent ? 'Code Sent' : 'Send Reset Code',
                onPressed: () => setState(() => codeSent = true),
              ),
              if (codeSent) ...[
                const SizedBox(height: 28),
                const Text('Enter verification code', style: TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                const _OtpFields(),
                const SizedBox(height: 18),
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Didn\'t receive a code? Resend'),
                  ),
                ),
              ],
              const SizedBox(height: 45),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.signIn),
                  child: const Text('Back to Sign In'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpFields extends StatelessWidget {
  const _OtpFields();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        4,
            (index) => SizedBox(
          width: 58,
          child: TextField(
            autofocus: index == 0,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            style: const TextStyle(color: AppColors.text, fontSize: 19, fontWeight: FontWeight.w800),
            decoration: const InputDecoration(counterText: ''),
          ),
        ),
      ),
    );
  }
}
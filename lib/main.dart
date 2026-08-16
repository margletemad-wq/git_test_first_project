import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'pages/forgot_password_page.dart';
import 'pages/home_page.dart';
import 'pages/location_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/owner_place_setup_page.dart';
import 'pages/profile_setup_page.dart';
import 'pages/role_selection_page.dart';
import 'pages/sign_in_page.dart';
import 'pages/sign_up_page.dart';

void main() {
  runApp(const AroundUApp());
}

class AroundUApp extends StatelessWidget {
  const AroundUApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AroundU',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.welcome,
      routes: {
        AppRoutes.welcome: (_) => const WelcomePage(),
        AppRoutes.features: (_) => const FeaturesPage(),
        AppRoutes.location: (_) => const LocationPage(),
        AppRoutes.roleSelection: (_) => const RoleSelectionPage(),
        //AppRoutes.profileSetup: (_) => const ProfileSetupPage(),
        AppRoutes.ownerPlaceSetup: (_) => const OwnerPlaceSetupPage(),
        //AppRoutes.signIn: (_) => const SignInPage(),
        //AppRoutes.signUp: (_) => const SignUpPage(),
       // AppRoutes.forgotPassword: (_) => const ForgotPasswordPage(),
        AppRoutes.home: (_) => const HomePage(),
      },
    );
  }
}

abstract final class AppRoutes {
  static const welcome = '/';
  static const features = '/features';
  static const location = '/location';
  static const roleSelection = '/role-selection';
  static const profileSetup = '/profile-setup';
  static const ownerPlaceSetup = '/owner-place-setup';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
}

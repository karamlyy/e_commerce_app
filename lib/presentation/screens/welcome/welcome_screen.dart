import 'package:e_commerce_app/presentation/screens/welcome/welcome_body.dart';
import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UIColor.background,
      body: WelcomeBody()
    );
  }
}


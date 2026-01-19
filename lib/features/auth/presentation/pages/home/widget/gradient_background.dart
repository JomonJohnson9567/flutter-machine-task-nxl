// widgets/gradient_background.dart
import 'package:flutter/material.dart';
 import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';

 
class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.gradientStart, AppColors.gradientEnd],
        ),
      ),
      child: child,
    );
  }
}

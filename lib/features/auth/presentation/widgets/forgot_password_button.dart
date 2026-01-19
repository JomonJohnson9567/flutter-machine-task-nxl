import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';
import '../providers/auth_form_provider.dart';

class ForgotPasswordButton extends StatelessWidget {
  const ForgotPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthFormProvider>(
      builder: (context, formProvider, child) {
        if (!formProvider.isLoginMode) return const SizedBox.shrink();
        return Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Forgot Password?.."),
                  backgroundColor: AppColors.error,
                ),
              );
            },
            child: Text(
              'Forgot Password?',
              style: TextStyle(
                color: AppColors.textBlue,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      },
    );
  }
}

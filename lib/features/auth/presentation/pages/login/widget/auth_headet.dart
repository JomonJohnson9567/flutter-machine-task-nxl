import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';
import '../../../providers/auth_form_provider.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 40.h, 24.w, 40.h),
      child: Consumer<AuthFormProvider>(
        builder: (context, formProvider, child) {
          return Column(
            children: [
              Text(
                formProvider.isLoginMode ? 'Welcome Back' : 'Create Account',
                style: TextStyle(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                formProvider.isLoginMode
                    ? 'Sign in to continue'
                    : 'Sign up to get started',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.white.withOpacity(0.9),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

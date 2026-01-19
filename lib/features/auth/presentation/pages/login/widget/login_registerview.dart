import 'package:flutter/material.dart';
import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/home/widget/gradient_background.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/login/widget/auth_form.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/login/widget/auth_headet.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/widgets/auth_toggle_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginRegisterView extends StatelessWidget {
  const LoginRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              const AuthHeader(),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.all(Radius.circular(30.r)),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(24.0.r),
                          child: const AuthFormContent(),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: 24.h),
                        child: const AuthToggleButton(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

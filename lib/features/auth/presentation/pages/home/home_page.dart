import 'package:flutter/material.dart';
import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/home/widget/custom_appbar.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/home/widget/error_state.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/home/widget/gradient_background.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/home/widget/logout_button.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/home/widget/logout_dialog.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/home/widget/profile_avatar.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/home/widget/welcome.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          if (authProvider.status == AuthStatus.authenticated &&
              authProvider.user != null) {
            return GradientBackground(
              child: SafeArea(
                child: Column(
                  children: [
                    const CustomAppBar(),
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(top: 10.h),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.all(Radius.circular(30.r)),
                        ),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: EdgeInsets.all(24.0.r),
                            child: Column(
                              children: [
                                SizedBox(height: 20.h),
                                ProfileAvatar(
                                  displayName: authProvider.user!.displayName,
                                  email: authProvider.user!.email,
                                ),
                                SizedBox(height: 24.h),
                                WelcomeSection(
                                  displayName: authProvider.user!.displayName,
                                  email: authProvider.user!.email,
                                ),
                                SizedBox(height: 40.h),
                                SizedBox(height: 32.h),
                                LogoutButton(
                                  onPressed: () {
                                    LogoutDialog.show(context);
                                  },
                                ),
                                SizedBox(height: 20.h),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return const ErrorState();
        },
      ),
    );
  }
}

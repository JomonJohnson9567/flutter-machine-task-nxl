import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';
import '../providers/auth_provider.dart';
import '../providers/auth_form_provider.dart';

class AuthSubmitButton extends StatelessWidget {
  const AuthSubmitButton({super.key});

  Future<void> _submit(
    BuildContext context,
    AuthFormProvider formProvider,
    AuthProvider authProvider,
  ) async {
    if (formProvider.isValid) {
      if (formProvider.isLoginMode) {
        await authProvider.login(formProvider.email, formProvider.password);
      } else {
        await authProvider.register(
          formProvider.name,
          formProvider.email,
          formProvider.password,
        );
      }

      if (context.mounted && authProvider.status == AuthStatus.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage ?? 'Authentication failed'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } else {
      // Dispatch validation trigger to show errors
      formProvider.submit();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in valid details.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, AuthFormProvider>(
      builder: (context, authProvider, formProvider, child) {
        if (authProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.gradientStart, AppColors.gradientEnd],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(30.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.gradientEnd.withOpacity(0.3),
                blurRadius: 8.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: () => _submit(context, formProvider, authProvider),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.r),
              ),
            ),
            child: Text(
              formProvider.isLoginMode ? 'Login' : 'Register',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }
}

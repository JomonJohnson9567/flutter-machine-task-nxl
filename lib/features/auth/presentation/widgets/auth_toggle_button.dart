import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../providers/auth_form_provider.dart';

class AuthToggleButton extends StatelessWidget {
  const AuthToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthFormProvider>(
      builder: (context, formProvider, child) {
        return TextButton(
          onPressed: () => formProvider.toggleMode(),
          child: Text(
            formProvider.isLoginMode
                ? 'Don\'t have an account? Register'
                : 'Already have an account? Login',
            style: TextStyle(fontSize: 14.sp),
          ),
        );
      },
    );
  }
}

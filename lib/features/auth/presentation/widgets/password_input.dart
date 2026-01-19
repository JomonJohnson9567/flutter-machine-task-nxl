import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';
import '../providers/auth_form_provider.dart';

class PasswordInput extends StatelessWidget {
  const PasswordInput({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthFormProvider>(
      builder: (context, formProvider, child) {
        return TextFormField(
          decoration: InputDecoration(
            labelText: 'Password',
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.r),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 2.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.r),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 2.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.r),
              borderSide: const BorderSide(color: Colors.blue, width: 2.0),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 20.w,
              vertical: 16.h,
            ),
            prefixIcon: const Icon(Icons.lock, color: Colors.blue),
            suffixIcon: IconButton(
              icon: Icon(
                formProvider.isPasswordVisible
                    ? Icons.visibility
                    : Icons.visibility_off,
                color: AppColors.iconGrey,
              ),
              onPressed: () => formProvider.togglePasswordVisibility(),
            ),
            errorText: formProvider.passwordError,
          ),
          obscureText: !formProvider.isPasswordVisible,
          inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          onChanged: (value) => formProvider.setPassword(value),
        );
      },
    );
  }
}

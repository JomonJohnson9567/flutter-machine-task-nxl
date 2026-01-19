import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';
import '../providers/auth_form_provider.dart';

class ConfirmPasswordInput extends StatelessWidget {
  const ConfirmPasswordInput({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthFormProvider>(
      builder: (context, formProvider, child) {
        if (formProvider.isLoginMode) return const SizedBox.shrink();
        return Column(
          children: [
            SizedBox(height: 16.h),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Confirm Password',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                    width: 2.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                    width: 2.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.r),
                  borderSide: const BorderSide(color: Colors.blue, width: 2.0),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 16.h,
                ),
                prefixIcon: const Icon(Icons.lock_outline, color: Colors.blue),
                suffixIcon: IconButton(
                  icon: Icon(
                    formProvider.isConfirmPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: AppColors.iconGrey,
                  ),
                  onPressed: () =>
                      formProvider.toggleConfirmPasswordVisibility(),
                ),
                errorText: formProvider.confirmPasswordError,
              ),
              obscureText: !formProvider.isConfirmPasswordVisible,
              inputFormatters: [
                FilteringTextInputFormatter.deny(RegExp(r'\s')),
              ],
              onChanged: (value) => formProvider.setConfirmPassword(value),
            ),
          ],
        );
      },
    );
  }
}

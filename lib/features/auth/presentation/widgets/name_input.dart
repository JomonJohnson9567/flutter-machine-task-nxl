import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../providers/auth_form_provider.dart';

class NameInput extends StatelessWidget {
  const NameInput({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthFormProvider>(
      builder: (context, formProvider, child) {
        if (formProvider.isLoginMode) return const SizedBox.shrink();
        return Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Name',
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
                prefixIcon: const Icon(Icons.person, color: Colors.blue),
                errorText: formProvider.nameError,
              ),
              onChanged: (value) => formProvider.setName(value),
            ),
            SizedBox(height: 16.h),
          ],
        );
      },
    );
  }
}

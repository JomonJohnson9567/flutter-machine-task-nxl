// widgets/custom_app_bar.dart
import 'package:flutter/material.dart';
import 'package:flutter_machine_task_auth_provider/core/constants/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10.0.r),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            'Home',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

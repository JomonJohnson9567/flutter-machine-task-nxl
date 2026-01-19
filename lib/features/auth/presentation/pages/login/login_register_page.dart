import 'package:flutter/material.dart';
import 'package:flutter_machine_task_auth_provider/features/auth/presentation/pages/login/widget/login_registerview.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_form_provider.dart';
 
import '../../../../../core/di/injection_container.dart';

class LoginRegisterPage extends StatelessWidget {
  const LoginRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => sl<AuthFormProvider>(),
      child: const LoginRegisterView(),
    );
  }
}

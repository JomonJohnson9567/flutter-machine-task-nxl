import 'package:flutter/foundation.dart';

class AuthFormProvider extends ChangeNotifier {
  String _name = '';
  String _email = '';
  String _password = '';
  String _confirmPassword = '';
  bool _isLoginMode = true;
  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;
  bool _isValid = false;
  bool _showErrors = false;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Getters
  String get name => _name;
  String get email => _email;
  String get password => _password;
  String get confirmPassword => _confirmPassword;
  bool get isLoginMode => _isLoginMode;
  String? get nameError => _nameError;
  String? get emailError => _emailError;
  String? get passwordError => _passwordError;
  String? get confirmPasswordError => _confirmPasswordError;
  bool get isValid => _isValid;
  bool get showErrors => _showErrors;
  bool get isPasswordVisible => _isPasswordVisible;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;

  void setName(String name) {
    _name = name;
    _validate();
    notifyListeners();
  }

  void setEmail(String email) {
    _email = email;
    _validate();
    notifyListeners();
  }

  void setPassword(String password) {
    _password = password;
    _validate();
    notifyListeners();
  }

  void setConfirmPassword(String confirmPassword) {
    _confirmPassword = confirmPassword;
    _validate();
    notifyListeners();
  }

  void toggleMode() {
    _isLoginMode = !_isLoginMode;
    _nameError = null;
    _emailError = null;
    _passwordError = null;
    _confirmPasswordError = null;
    _showErrors = false;
    _validate();
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

  void submit() {
    _showErrors = true;
    _validate();
    notifyListeners();
  }

  void _validate() {
    String? nameErr;
    String? emailErr;
    String? passErr;
    String? confirmErr;

    // Validate Name (only if Register)
    if (!_isLoginMode && _name.isEmpty) {
      nameErr = 'Please enter your name';
    }

    // Validate Email
    if (_email.isEmpty) {
      emailErr = 'Please enter your email';
    } else {
      final emailRegex = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      );
      if (!emailRegex.hasMatch(_email)) {
        emailErr = 'Please enter a valid email address';
      }
    }

    // Validate Password
    if (_password.isEmpty) {
      passErr = 'Please enter a password';
    } else if (_password.length < 6) {
      passErr = 'Password must be at least 6 characters';
    }

    // Validate Confirm Password (only if Register)
    if (!_isLoginMode) {
      if (_confirmPassword.isEmpty) {
        confirmErr = 'Please confirm your password';
      } else if (_confirmPassword != _password) {
        confirmErr = 'Passwords do not match';
      }
    }

    // Calculate Is Valid
    _isValid = (_isLoginMode
        ? (emailErr == null &&
              passErr == null &&
              _email.isNotEmpty &&
              _password.isNotEmpty)
        : (nameErr == null &&
              emailErr == null &&
              passErr == null &&
              confirmErr == null &&
              _name.isNotEmpty &&
              _email.isNotEmpty &&
              _password.isNotEmpty &&
              _confirmPassword.isNotEmpty));

    // Update errors only if showErrors is true
    _nameError = _showErrors ? nameErr : null;
    _emailError = _showErrors ? emailErr : null;
    _passwordError = _showErrors ? passErr : null;
    _confirmPasswordError = _showErrors ? confirmErr : null;
  }
}

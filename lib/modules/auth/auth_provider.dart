import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  final String _validEmail = 'mobile@alisonsgroup.com';
  final String _validPassword = '12345678';

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _errorMessage = null;
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      _setError('Email and password cannot be empty');
      return false;
    }

    if (email == _validEmail && password == _validPassword) {
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _setError('Invalid email or password');
      return false;
    }
  }

  void _setError(String message) {
    _isLoading = false;
    _errorMessage = message;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/data/login_repository.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/signup_viewmodel.dart';

class LoginState {
  final bool isLoading;
  final bool isPasswordVisible;
  final String? errorMessage;
  final String? emailError;
  final String? passwordError;

  const LoginState ({
    this.isLoading = false,
    this.isPasswordVisible = false,
    this.errorMessage,
    this.emailError,
    this.passwordError,
});

  LoginState copyWith({
    bool? isLoading,
    bool? isPasswordVisible,
    String? errorMessage,
    String? emailError,
    String? passwordError,
}) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      errorMessage: errorMessage,
      emailError: emailError,
      passwordError: passwordError,
    );
  }
}

class LoginViewModel extends StateNotifier<LoginState> {
  final LoginRepository repository;
  LoginViewModel(this.repository) : super(const LoginState());


  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);

  }
  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  bool validateFields() {
    String? emailError, passwordError;

    if (emailController.text.isEmpty) {
      emailError = "Email is required";
    }else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
    .hasMatch(emailController.text))  {
      emailError = "Invalid email format";
    }
    if (passwordController.text.isEmpty) {
      passwordError = "Password is required";
    }
    if (emailError != null || passwordError != null) {
      state = state.copyWith(
        emailError: emailError,
        passwordError: passwordError,
      );
      return false;

    }

    state = state.copyWith(emailError: null, passwordError: null);
    return true;
  }
  Future<bool> loginUser() async {
    try {
      state = state.copyWith(isLoading: true,  errorMessage: null);
      await repository.login(
     email: emailController.text.trim(),
     password: passwordController.text.trim(),);
      state = state.copyWith(isLoading: false);
      return true;

    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }
}

final loginRepositoryProvider =
Provider((ref) => LoginRepository(ref.read(apiClientProvider)));

final loginViewModelProvider =
StateNotifierProvider.autoDispose<LoginViewModel, LoginState>((ref) {
  return LoginViewModel(ref.read(loginRepositoryProvider));
});



import 'package:flutter/material.dart';
import 'package:moviea_app/app/app.locator.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class RegisterViewModel extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  final _navigationService = locator<NavigationService>();

  final fullNameController = TextEditingController();
  final mobileController = TextEditingController();
  final passwordController = TextEditingController();
  final emailController = TextEditingController();

  void navigateToLogin() {
    _navigationService.back();
  }

  @override
  void dispose() {
    fullNameController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }
}

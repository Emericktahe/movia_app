import 'package:flutter/material.dart';
import 'package:moviea_app/app/app.bottomsheets.dart';
import 'package:moviea_app/app/app.dialogs.dart';
import 'package:moviea_app/app/app.locator.dart';
import 'package:moviea_app/app/app.router.dart';
import 'package:moviea_app/ui/common/app_strings.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class LoginViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();

  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void navigateToRegister() {
    _navigationService.navigateTo(Routes.registerView);
  }

  void navigateToHome() {
    _navigationService.navigateTo(Routes.homeView);
  }

  void initialise() {
    // TODO: implement initialise
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

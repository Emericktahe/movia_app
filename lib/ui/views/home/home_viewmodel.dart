import 'package:flutter/material.dart';
import 'package:moviea_app/app/app.bottomsheets.dart';
import 'package:moviea_app/app/app.dialogs.dart';
import 'package:moviea_app/app/app.locator.dart';
import 'package:moviea_app/app/app.router.dart';
import 'package:moviea_app/ui/common/app_strings.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class HomeViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final controller = PersistentTabController(initialIndex: 0);

  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void navigateToRegister() {
    _navigationService.navigateTo(Routes.registerView);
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

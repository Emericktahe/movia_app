import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:moviea_app/ui/views/login/login_viewmodel.dart';
import 'package:moviea_app/ui/views/register/register_view.dart';
import 'package:moviea_app/ui/views/register/register_view.dart' as routes;
import 'package:moviea_app/ui/widgets/app_button.dart';
import 'package:moviea_app/ui/widgets/app_text_form.dart';
import 'package:moviea_app/ui/widgets/build_social_button.dart';
import 'package:stacked/stacked.dart';
import 'package:moviea_app/ui/common/app_colors.dart';
import 'package:moviea_app/ui/common/ui_helpers.dart';

import '../../../app/app.router.dart';

class LoginView extends StackedView<LoginViewModel> {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, LoginViewModel vm, Widget? child) {
    return Scaffold(
      backgroundColor: kcScaffoldBackgroundColor,
      body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: ListView(children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage(
                'assets/logo/logo_app.png',
              ),
              backgroundColor: Colors.transparent,
            ),
            const Gap(10),
            const Text(
              'Bienvenue sur Moviea',
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: kcDarkGreyColor),
              textAlign: TextAlign.center,
            ),
            const Text(
              'Découvrez les meilleurs films et séries de la semaine',
              style: TextStyle(fontSize: 20, color: kcBackgroundColor),
              textAlign: TextAlign.center,
            ),
            const Gap(20),
            const Text(
              'Connectez-vous pour accéder à toutes les fonctionnalités',
              style: TextStyle(fontSize: 15, color: kcDarkGreyColor),
              textAlign: TextAlign.center,
            ),
            const Gap(20),
            AppTextForm(
              label: 'Email',
              hintText: 'Email',
              suffixIcon: Icons.email_outlined,
              controller: vm.emailController,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const Gap(10),
            AppTextForm(
              isObscure: true,
              label: 'Password',
              hintText: 'Password',
              suffixIcon: Icons.lock_outline,
              controller: vm.passwordController,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'Mot de passe oublié?',
                  style: TextStyle(color: kcPrimaryColor),
                ),
              ),
            ),
            AppButton(
              onPressed: vm.navigateToHome,
              child: const Text('Login',
                  style: TextStyle(
                    fontSize: 16,
                  )),
            ),
            const Gap(20),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: kcDarkGreyColor.withOpacity(0.2),
                    thickness: 1,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Continuez avec vos comptes sociaux',
                    style: TextStyle(
                      color: kcDarkGreyColor.withOpacity(0.5),
                      fontSize: 15,
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: kcDarkGreyColor.withOpacity(0.2),
                    thickness: 1,
                  ),
                ),
              ],
            ),
            const Gap(20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BuildSocialButton(assetPath: 'assets/logo/google.png'),
                BuildSocialButton(assetPath: 'assets/logo/facebook.png'),
                BuildSocialButton(assetPath: 'assets/logo/ios.png'),
              ],
            ),
            const Gap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Vous n'avez pas de compte?"),
                const Gap(5),
                TextButton(
                  onPressed: vm.navigateToRegister,
                  child: const Text(
                    'Inscrivez-vous',
                    style: TextStyle(color: kcPrimaryColor),
                  ),
                ),
              ],
            )
          ])),
    );
  }

  @override
  LoginViewModel viewModelBuilder(BuildContext context) => LoginViewModel();
}

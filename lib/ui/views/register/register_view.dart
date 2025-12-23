import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:moviea_app/ui/views/register/register_viewmodel.dart';
import 'package:moviea_app/ui/widgets/app_button.dart';
import 'package:moviea_app/ui/widgets/app_text_form.dart';
import 'package:moviea_app/ui/widgets/build_social_button.dart';
import 'package:stacked/stacked.dart';
import 'package:moviea_app/ui/common/app_colors.dart';

class RegisterView extends StackedView<RegisterViewModel> {
  const RegisterView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, RegisterViewModel vm, Widget? child) {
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
              'Créer un compte sur Moviea',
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
              'Inscrivez vous pour accéder à toutes les fonctionnalités',
              style: TextStyle(fontSize: 15, color: kcDarkGreyColor),
              textAlign: TextAlign.center,
            ),
            const Gap(20),
            AppTextForm(
              label: 'Full Name',
              hintText: 'Full Name',
              suffixIcon: Icons.person_outline,
              controller: vm.fullNameController,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const Gap(10),
            AppTextForm(
              label: 'Mobile Number',
              hintText: 'Mobile Number',
              suffixIcon: Icons.phone_outlined,
              controller: vm.mobileController,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const Gap(10),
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
            const Gap(20),
            AppButton(
              onPressed: () {},
              child: const Text('Register',
                  style: TextStyle(
                    fontSize: 16,
                  )),
            ),
            const Gap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Vous avez deja un compte?"),
                const Gap(5),
                TextButton(
                  // onPressed: () {},
                  onPressed: vm.navigateToLogin,
                  child: const Text(
                    'Se connecter',
                    style: TextStyle(color: kcPrimaryColor),
                  ),
                ),
              ],
            )
          ])),
    );
  }

  @override
  RegisterViewModel viewModelBuilder(BuildContext context) =>
      RegisterViewModel();
}

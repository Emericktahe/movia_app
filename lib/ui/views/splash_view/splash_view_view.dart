import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:moviea_app/app/app.router.dart';
import 'package:moviea_app/ui/views/caroussel/caroussel_view.dart';
import 'package:moviea_app/ui/views/home/home_view.dart';
import 'package:stacked/stacked.dart';

import 'splash_view_viewmodel.dart';

class SplashViewView extends StackedView<SplashViewViewModel> {
  const SplashViewView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    SplashViewViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: Center(
            // child: Image.asset('assets/logo/logo_app.png'),
            child: AnimatedSplashScreen(
          splash: Lottie.asset('assets/lottie/movie.json'),
          nextScreen: const CarousselView(),
          splashTransition: SplashTransition.fadeTransition,
          backgroundColor: Theme.of(context).colorScheme.surface,
          duration: 5000,
          splashIconSize: 200,
        )));
  }

  @override
  SplashViewViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      SplashViewViewModel();
}

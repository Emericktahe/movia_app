import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:moviea_app/ui/views/home/home_view.dart';
import 'package:moviea_app/ui/views/home/home_view.dart' as viewModel;
import 'package:stacked/stacked.dart';

import 'caroussel_viewmodel.dart';

class CarousselView extends StackedView<CarousselViewModel> {
  const CarousselView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    CarousselViewModel viewModel,
    Widget? child,
  ) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: IntroductionScreen(
        pages: viewModel.listPagesViewModel,
        showSkipButton: true,
        skip: const Text(
          "Passer",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        next: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.redAccent.withOpacity(0.5),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Icon(
            Icons.arrow_forward_rounded,
            color: Colors.black,
          ),
        ),
        done: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.redAccent.withOpacity(0.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            "C'est parti !",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        onDone: viewModel.navigateToLogin,
        // onSkip: () {
        //   viewModelHomeView();
        // },
        dotsDecorator: DotsDecorator(
          size: const Size.square(8.0),
          activeSize: const Size(24.0, 8.0),
          activeColor: const Color(0xFFE50914),
          color: Colors.white24,
          spacing: const EdgeInsets.symmetric(horizontal: 4.0),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        globalBackgroundColor: Colors.transparent,
        isProgressTap: true,
        showNextButton: true,
        freeze: false,
        animationDuration: 400,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  CarousselViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      CarousselViewModel();
}

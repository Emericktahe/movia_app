import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:lottie/lottie.dart';
import 'package:moviea_app/app/app.locator.dart';
import 'package:moviea_app/app/app.router.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class CarousselViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();

  // Decoration moderne sans cercle pour les images/Lottie
  PageDecoration get _pageDecoration => const PageDecoration(
        titleTextStyle: TextStyle(
          fontSize: 28.0,
          fontWeight: FontWeight.bold,
          color: Colors.redAccent,
        ),
        bodyTextStyle: TextStyle(
          fontSize: 16.0,
          color: Colors.black,
          height: 2,
        ),
        imagePadding: EdgeInsets.only(top: 40, bottom: 24),
        contentMargin: EdgeInsets.symmetric(horizontal: 24),
        pageColor: Colors.white,
        bodyFlex: 2,
        imageFlex: 4,
        footerPadding: EdgeInsets.only(top: 16, bottom: 8),
      );

  List<PageViewModel> get listPagesViewModel => [
        PageViewModel(
          title: "Découvrez les films",
          body:
              "Explorez des milliers de films et séries avec des recommandations personnalisées.",
          // Remplacez par votre fichier Lottie
          image: Lottie.asset(
            "assets/lottie/panda.json",
            height: 280,
            fit: BoxFit.contain,
          ),
          decoration: _pageDecoration,
        ),
        PageViewModel(
          title: "Créez votre watchlist",
          body:
              "Sauvegardez vos films préférés et ne manquez jamais une sortie.",
          // Remplacez par votre fichier Lottie
          image: Lottie.asset(
            "assets/lottie/theatre.json",
            height: 280,
            fit: BoxFit.contain,
          ),
          decoration: _pageDecoration,
        ),
        PageViewModel(
          title: "Prêt à commencer ?",
          body: "Rejoignez des millions de cinéphiles dès maintenant !",
          // Remplacez par votre fichier Lottie
          image: Lottie.asset(
            "assets/lottie/ticket.json",
            height: 280,
            fit: BoxFit.contain,
          ),
          decoration: _pageDecoration,
        ),
      ];

  void navigateToLogin() {
    _navigationService.navigateTo(Routes.loginView);
  }
}

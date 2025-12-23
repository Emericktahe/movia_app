import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:moviea_app/ui/views/register/register_view.dart';
import 'package:moviea_app/ui/views/register/register_view.dart' as routes;
import 'package:moviea_app/ui/widgets/app_button.dart';
import 'package:moviea_app/ui/widgets/app_text_form.dart';
import 'package:moviea_app/ui/widgets/build_social_button.dart';
import 'package:moviea_app/ui/widgets/animated_nav_icon.dart';
import 'package:stacked/stacked.dart';
import 'package:moviea_app/ui/common/app_colors.dart';
import 'package:moviea_app/ui/common/ui_helpers.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import '../../../app/app.router.dart';
import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, HomeViewModel vm, Widget? child) {
    return PersistentTabView(
      context,
      controller: vm.controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      handleAndroidBackButtonPress: true,
      resizeToAvoidBottomInset: true,
      stateManagement: true,
      hideNavigationBarWhenKeyboardAppears: true,
      popBehaviorOnSelectedNavBarItemPress: PopBehavior.all,
      padding: const EdgeInsets.only(top: 8),
      backgroundColor: kcScaffoldBackgroundColor,
      isVisible: true,
      animationSettings: const NavBarAnimationSettings(
        navBarItemAnimation: ItemAnimationSettings(
          duration: Duration(milliseconds: 400),
          curve: Curves.ease,
        ),
        screenTransitionAnimation: ScreenTransitionAnimationSettings(
          animateTabTransition: true,
          duration: Duration(milliseconds: 200),
          screenTransitionAnimationType: ScreenTransitionAnimationType.fadeIn,
        ),
      ),
      confineToSafeArea: true,
      navBarHeight: kBottomNavigationBarHeight,
      navBarStyle: NavBarStyle.style10,
    );
  }

  List<Widget> _buildScreens() {
    return [
      const Center(child: Text('Accueil')),
      const Center(child: Text('Recherche')),
      const Center(child: Text('Favoris')),
      const Center(child: Text('Profil')),
      const Center(child: Text('Paramètres')),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.home),
        title: "Accueil",
        activeColorPrimary: kcPrimaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.search),
        title: "Recherche",
        activeColorPrimary: kcPrimaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.favorite),
        title: "Favoris",
        activeColorPrimary: kcPrimaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.person),
        title: "Profil",
        activeColorPrimary: kcPrimaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.settings),
        title: "Paramètres",
        activeColorPrimary: kcPrimaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
    ];
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}

import 'package:car_rental_system/Signuppage.dart';
import 'package:car_rental_system/loginpage.dart';
import 'package:car_rental_system/onboarding.dart';

import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/loginpage.dart';

import 'package:flutter/material.dart';

class RouteGenerator {
  static navigateToPage(BuildContext context, String route,
      {dynamic arguments}) {
    Navigator.push(context,
        generateRoute(RouteSettings(name: route, arguments: arguments)));
  }

  static navigateToPageWithoutStack(BuildContext context, String route,
      {dynamic arguments}) {
    Navigator.pushAndRemoveUntil(
        context,
        generateRoute(RouteSettings(name: route, arguments: arguments)),
        (route) => false);
  }

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) => const Login());
        case Routes.signupRoute:
        return MaterialPageRoute(builder: (_) => const Signuppage());

        case Routes.onboardingRoute:
        return MaterialPageRoute(builder:(_) => const Onboarding());
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                      child: Text('No route defined for ${settings.name}')),
                ));
    }
  }
}

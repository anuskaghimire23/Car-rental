import 'package:car_rental_system/DateSelection.dart';
import 'package:car_rental_system/Payement.dart';
import 'package:car_rental_system/Reset.dart';
import 'package:car_rental_system/Signuppage.dart';
import 'package:car_rental_system/Verification.dart';
import 'package:car_rental_system/carDetails.dart';
import 'package:car_rental_system/core/utils/Billing.dart';
import 'package:car_rental_system/forgetpassword.dart';
import 'package:car_rental_system/homepage.dart';
import 'package:car_rental_system/loginpage.dart';
import 'package:car_rental_system/onboarding.dart';

import 'package:car_rental_system/core/utils/route_const.dart';
import 'package:car_rental_system/searchpage.dart';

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
        return MaterialPageRoute(builder: (_) => const Loginpage());
      case Routes.signupRoute:
        return MaterialPageRoute(builder: (_) => const Signuppage());

      case Routes.onboardingRoute:
        return MaterialPageRoute(builder: (_) => const Onboarding());
      case Routes.ForgetpasswordRoute:
        return MaterialPageRoute(builder: (_) => const Forgetpassword());
      case Routes.VerificationRoute:
        return MaterialPageRoute(builder: (_) => const Verification());
      case Routes.ResetRoute:
        return MaterialPageRoute(builder: (_) => const Reset());
      case Routes.HomepageRoute:
        return MaterialPageRoute(builder: (_) => const Homepage());
      case Routes.carDetailsRoute:
        return MaterialPageRoute(builder: (_) => const Cardetails());
      case Routes.PayementRoute:
        return MaterialPageRoute(builder: (_) => const Payement());
      case Routes.BillingRoute:
        return MaterialPageRoute(builder: (_) => const Billing());
      case Routes.DateSelectionRoute:
        return MaterialPageRoute(builder: (_) => const DateSelection());

 case Routes.searchRoute:
        return MaterialPageRoute(builder: (_) => Searchpage(query: '',));

      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                      child: Text('No route defined for ${settings.name}')),
                ));
    }
  }
}

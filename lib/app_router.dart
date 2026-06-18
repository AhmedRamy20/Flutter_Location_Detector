import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:location_detector_app/buiseness%20logic/cubit/phone/auth_cubit.dart';
import 'package:location_detector_app/constants/strings/strings.dart';
import 'package:location_detector_app/constants/terms_policy_text.dart';
import 'package:location_detector_app/presentation/views/login_view.dart';
import 'package:location_detector_app/presentation/views/map_view.dart';
import 'package:location_detector_app/presentation/views/otp_view.dart';
import 'package:location_detector_app/presentation/views/policies_view.dart';

class AppRouter {
  late AuthCubit authCubit;

  AppRouter() {
    authCubit = AuthCubit();
  }

  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case loginView:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<AuthCubit>.value(
            value: authCubit,
            child: LoginView(),
          ),
        );

      case otpView:
        final phone = settings.arguments as String;

        return MaterialPageRoute(
          builder: (_) => BlocProvider<AuthCubit>.value(
            value: authCubit,
            child: OtpView(phoneNumber: phone),
          ),
        );

      case mapView:
        return MaterialPageRoute(builder: (_) => const MapView());
      case terms:
        return MaterialPageRoute(
          builder: (_) =>
              LegalScreen(title: "Terms & Conditions", content: termsContent),
        );
      case privacy:
        return MaterialPageRoute(
          builder: (_) =>
              LegalScreen(title: "Terms & Conditions", content: privacyContent),
        );

      default:
        return null;
    }
  }

  void dispose() {
    authCubit.close();
  }
}

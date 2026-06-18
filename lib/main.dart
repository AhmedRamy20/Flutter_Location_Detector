import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:location_detector_app/app_router.dart';
import 'package:location_detector_app/constants/strings/strings.dart';
import 'package:location_detector_app/firebase_options.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

late String initialRoute;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseAuth.instance.authStateChanges().listen((user) {
    if (user == null) {
      initialRoute = loginView;
    } else {
      initialRoute = mapView;
    }
  });
  runApp(MyApp(appRouter: AppRouter()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.appRouter});

  final AppRouter appRouter;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Location app',
      theme: ThemeData(
        extensions: const [
          MaterialPinThemeExtension(
            theme: MaterialPinTheme(entryAnimation: MaterialPinAnimation.scale),
          ),
        ],
      ),
      initialRoute: initialRoute,
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}

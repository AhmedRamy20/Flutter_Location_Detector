import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:location_detector_app/buiseness logic/cubit/phone/auth_cubit.dart';
import 'package:location_detector_app/buiseness logic/cubit/phone/auth_state.dart';
import 'package:location_detector_app/constants/strings/strings.dart';
import 'package:location_detector_app/presentation/widgets/auth/footer_text.dart';
import 'package:location_detector_app/presentation/widgets/auth/intro_text.dart';
import 'package:location_detector_app/presentation/widgets/auth/next_button.dart';
import 'package:location_detector_app/presentation/widgets/auth/phone_form_field.dart';
import 'package:location_detector_app/presentation/widgets/auth/social_login_section.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final controller = TextEditingController();
  final formKey = GlobalKey<FormState>();

  String generateFlag() => "🇪🇬";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.pushReplacementNamed(context, mapView);
          }

          if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },

        child: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            final isLoading = state is AuthLoading;

            return Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const IntroTexts(),
                    const SizedBox(height: 40),

                    PhoneFormField(
                      controller: controller,
                      generateCountryFlag: generateFlag,
                      validator: (value) =>
                          value!.isEmpty ? "Enter phone" : null,
                      onChanged: (_) {},
                    ),

                    const SizedBox(height: 30),

                    NextButton(
                      isLoading: isLoading,
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<AuthCubit>().submitPhoneNumber(
                            controller.text.trim(),
                          );
                        }
                      },
                    ),

                    const SizedBox(height: 20),

                    const SocialLoginSection(),

                    const SizedBox(height: 20),

                    FooterText(
                      onTerms: () {
                        Navigator.pushNamed(context, terms);
                      },
                      onPrivacy: () {
                        Navigator.pushNamed(context, privacy);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:location_detector_app/buiseness%20logic/cubit/phone/auth_cubit.dart';
import 'package:location_detector_app/buiseness%20logic/cubit/phone/auth_state.dart';
import 'package:location_detector_app/constants/colors/colors.dart';
import 'package:location_detector_app/constants/strings/strings.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'dart:developer' as devtools show log;

class OtpView extends StatefulWidget {
  const OtpView({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  String? otpCode;

  Widget _buildIntroTexts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Verify your phone number',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        RichText(
          text: TextSpan(
            text: 'Enter the 6-digit code sent to ',
            style: const TextStyle(color: Colors.black, fontSize: 16),
            children: [
              TextSpan(
                text: widget.phoneNumber,
                style: TextStyle(color: MyColors.blue),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPinField() {
    final screenWidth = MediaQuery.of(context).size.width;
    final cellWidth = (screenWidth - 100) / 6;
    return MaterialPinField(
      autoFocus: true,
      keyboardType: TextInputType.number,
      length: 6,
      obscureText: false,
      theme: MaterialPinTheme(
        shape: MaterialPinShape.outlined,
        borderRadius: BorderRadius.circular(5),
        cellSize: Size(cellWidth, 40),
        borderWidth: 1,
        focusedBorderColor: MyColors.blue,
        borderColor: MyColors.blue,
        fillColor: Colors.white,
        filledFillColor: MyColors.lightBlue,
        filledBorderColor: MyColors.blue,
        focusedFillColor: Colors.white,
        animationDuration: Duration(milliseconds: 300),
      ),

      onChanged: (value) {
        devtools.log(value);
      },
      onCompleted: (submittedCode) {
        otpCode = submittedCode;
      },
    );
  }

  Widget _buildVerifyButton(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: isLoading
                ? null
                : () {
                    if (otpCode == null || otpCode!.length != 6) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Enter valid OTP")),
                      );
                      return;
                    }

                    context.read<AuthCubit>().submitOtp(otpCode!);
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text(
                    "Verify",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
          ),
        );
      },
    );
  }

  void _showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  void _showError(BuildContext context, String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Error"),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {
          _showLoading(context);
        }

        if (state is AuthAuthenticated) {
          Navigator.pop(context);
          Navigator.pushReplacementNamed(context, mapView);
        }

        if (state is AuthError) {
          Navigator.pop(context);
          _showError(context, state.message);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildIntroTexts(),
                const SizedBox(height: 60),
                _buildPinField(),
                const SizedBox(height: 40),
                _buildVerifyButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

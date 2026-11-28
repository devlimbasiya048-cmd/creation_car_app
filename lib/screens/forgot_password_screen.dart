import 'package:flutter/material.dart';
import '../resources/app_colors.dart';
import '../controls/auth_widgets.dart';
import '../controls/auth_validators.dart';
import 'otp_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final contactController = TextEditingController();

  @override
  void dispose() {
    contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AuthTopBar(title: ''),
            const SizedBox(height: 38),
            const SizedBox(height: 24),
            const Center(
              child: Text(
                'FORGOT PASSWORD?',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Enter your mobile number or email to reset\nyour password',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 34),
            AuthField(
              label: 'Mobile Number / Email',
              hint: 'Enter your mobile number or email',
              controller: contactController,
              keyboardType: TextInputType.emailAddress,
              validator: AuthValidators.validateContact,
            ),
            const SizedBox(height: 24),
            AuthButton(
              label: 'SEND RESET CODE',
              onPressed: () {
                if (!_formKey.currentState!.validate()) {
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OtpScreen(
                      mobile: contactController.text.trim(),
                      isPasswordReset: true,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 28),
            Center(
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text(
                  'Back to Login',
                  style: TextStyle(
                    color: AppColors.primaryOrange,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}

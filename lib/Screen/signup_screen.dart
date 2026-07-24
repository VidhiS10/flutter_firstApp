import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../GetX/auth_controller.dart';
import '../widgets/custom_text_field.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({Key? key}) : super(key: key);

  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFFE0EAFC), Color(0xFFCFDEF3)], // Light subtle gradient
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isWideScreen = constraints.maxWidth > 800;

            if (isWideScreen) {
              return Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Center(child: _buildSignupForm(context, constraints)),
                  ),
                  Expanded(
                    flex: 1,
                    child: _buildBrandingSide(context),
                  ),
                ],
              );
            } else {
              return Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 40.0),
                        child: Text(
                          "Create Account",
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                        ),
                      ),
                      _buildSignupForm(context, constraints),
                    ],
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildBrandingSide(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.secondary,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.rocket_launch, size: 100, color: Colors.white),
            const SizedBox(height: 20),
            Text(
              "Join Us Today",
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 10),
            Text(
              "Start your journey right now.",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white70,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignupForm(BuildContext context, BoxConstraints constraints) {
    double formWidth = constraints.maxWidth > 800 ? 400 : constraints.maxWidth * 0.85;

    return Container(
      width: formWidth,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Sign Up",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          CustomTextField(
            labelText: 'Username',
            hintText: 'Choose a username',
            prefixIcon: Icons.person_outline,
            controller: authController.signupUsernameController,
          ),
          const SizedBox(height: 10),
          CustomTextField(
            labelText: 'Email',
            hintText: 'Enter your email',
            prefixIcon: Icons.email_outlined,
            controller: authController.signupEmailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 10),
          Obx(() => CustomTextField(
                labelText: 'Password',
                hintText: 'Create a password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                isPasswordVisible: authController.isSignupPasswordVisible.value,
                onVisibilityToggle: authController.toggleSignupPasswordVisibility,
                controller: authController.signupPasswordController,
              )),
          const SizedBox(height: 10),
          Obx(() => CustomTextField(
                labelText: 'Confirm Password',
                hintText: 'Repeat password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                isPasswordVisible: authController.isSignupConfirmPasswordVisible.value,
                onVisibilityToggle: authController.toggleSignupConfirmPasswordVisibility,
                controller: authController.signupConfirmPasswordController,
              )),
          const SizedBox(height: 30),
          Obx(() => ElevatedButton(
                onPressed: authController.isLoading.value ? null : authController.signup,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
                child: authController.isLoading.value
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        "Create Account",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
              )),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Already have an account? "),
              GestureDetector(
                onTap: () {
                  Get.back(); // Go back to login
                },
                child: Text(
                  "Sign In",
                  style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

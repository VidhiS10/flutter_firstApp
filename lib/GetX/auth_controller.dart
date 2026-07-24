import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  // Login Text Controllers
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  // Signup Text Controllers
  final signupUsernameController = TextEditingController();
  final signupEmailController = TextEditingController();
  final signupPasswordController = TextEditingController();
  final signupConfirmPasswordController = TextEditingController();

  // State Variables
  var isLoginPasswordVisible = false.obs;
  var isSignupPasswordVisible = false.obs;
  var isSignupConfirmPasswordVisible = false.obs;
  var isLoading = false.obs;

  void toggleLoginPasswordVisibility() {
    isLoginPasswordVisible.value = !isLoginPasswordVisible.value;
  }

  void toggleSignupPasswordVisibility() {
    isSignupPasswordVisible.value = !isSignupPasswordVisible.value;
  }

  void toggleSignupConfirmPasswordVisibility() {
    isSignupConfirmPasswordVisible.value = !isSignupConfirmPasswordVisible.value;
  }

  void login() async {
    if (loginEmailController.text.isEmpty || loginPasswordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill in all fields', snackPosition: SnackPosition.BOTTOM);
      return;
    }
    
    isLoading.value = true;
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
    
    Get.snackbar('Success', 'Logged in successfully', snackPosition: SnackPosition.BOTTOM);
    // Navigate to next screen e.g. Get.offAll(() => HomeScreen());
  }

  void signup() async {
    if (signupUsernameController.text.isEmpty || 
        signupEmailController.text.isEmpty || 
        signupPasswordController.text.isEmpty || 
        signupConfirmPasswordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill in all fields', snackPosition: SnackPosition.BOTTOM);
      return;
    }

    if (signupPasswordController.text != signupConfirmPasswordController.text) {
       Get.snackbar('Error', 'Passwords do not match', snackPosition: SnackPosition.BOTTOM);
       return;
    }

    isLoading.value = true;
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;

    Get.snackbar('Success', 'Account created successfully', snackPosition: SnackPosition.BOTTOM);
    // Navigate to next screen or login
    Get.back();
  }

  @override
  void onClose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();
    signupUsernameController.dispose();
    signupEmailController.dispose();
    signupPasswordController.dispose();
    signupConfirmPasswordController.dispose();
    super.onClose();
  }
}

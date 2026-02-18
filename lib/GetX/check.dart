import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

/// ---------------- APP ----------------
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      getPages: [
        GetPage(
          name: '/login',
          page: () => LoginPage(),
          binding: LoginBinding(),
        ),
      ],
    );
  }
}

/// ---------------- BINDING ----------------
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}

/// ---------------- CONTROLLER ----------------
class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final email = ''.obs;
  final password = ''.obs;
  final isLoading = false.obs;

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Invalid email address';
    }
    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  void submit() async {
    if (!formKey.currentState!.validate()) return;

    formKey.currentState!.save();

    isLoading.value = true;

    await Future.delayed(Duration(seconds: 2));

    isLoading.value = false;

    Get.snackbar(
      'Success',
      'Logged in successfully 🎉',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}

/// ---------------- VIEW ----------------
class LoginPage extends GetView<LoginController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: controller.emailValidator,
                onSaved: (value) => controller.email.value = value!,
              ),

              SizedBox(height: 16),

              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: controller.passwordValidator,
                onSaved: (value) => controller.password.value = value!,
              ),

              SizedBox(height: 24),

              Obx(() => SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.submit,
                  child: controller.isLoading.value
                      ? CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : Text('Login'),
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

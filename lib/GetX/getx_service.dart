import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  // Initialize the service ONCE
  Get.put(AuthService());

  runApp(const MyApp());
}

/* -------------------- SERVICE -------------------- */
class AuthService extends GetxService {
  var isLoggedIn = false.obs;

  void login() {
    isLoggedIn.value = true;
  }

  void logout() {
    isLoggedIn.value = false;
  }
}

/* -------------------- APP -------------------- */
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetX Service Demo',
      home: const LoginPage(),
    );
  }
}

/* -------------------- LOGIN PAGE -------------------- */
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService authService = Get.find<AuthService>();

    return Scaffold(
      appBar: AppBar(title: const Text("Login Page")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            authService.login();
            Get.to(() => const HomePage());
          },
          child: const Text("Login"),
        ),
      ),
    );
  }
}

/* -------------------- HOME PAGE -------------------- */
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService authService = Get.find<AuthService>();

    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Center(
        child: Obx(() {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                authService.isLoggedIn.value
                    ? "✅ User is Logged In"
                    : "❌ User is Logged Out",
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  authService.logout();
                },
                child: const Text("Logout"),
              ),
            ],
          );
        }),
      ),
    );
  }
}

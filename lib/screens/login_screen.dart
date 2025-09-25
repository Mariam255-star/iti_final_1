//import 'package:book/screens/signup_screen.dart';
import 'signup_screen.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool loading = false;
  String? errorMsg;

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => loading = true);
    try {
      await AuthService.signIn(
        emailController.text.trim(),
        passController.text.trim(),
      );
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() => errorMsg = e.toString());
    } finally {
      if (!mounted) return;
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: cs.primaryContainer.withAlpha(40),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.menu_book_rounded,
                        size: 84,
                        color: cs.primary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Welcome to Books App",
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: emailController,
                        decoration: const InputDecoration(hintText: "Email"),
                        validator: (v) => v == null || !v.contains("@")
                            ? "Enter valid email"
                            : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: passController,
                        decoration: const InputDecoration(hintText: "Password"),
                        obscureText: true,
                        validator: (v) =>
                            v == null || v.length < 6 ? "Min 6 chars" : null,
                      ),
                      const SizedBox(height: 16),
                      if (errorMsg != null)
                        Text(
                          errorMsg!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      loading
                          ? const CircularProgressIndicator()
                          : Column(
                              children: [
                                ElevatedButton(
                                  onPressed: login,
                                  child: const Text("Login"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const SignupScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text("Create account"),
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool loading = false;
  String? errorMsg;

  Future<void> signup() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => loading = true);
    try {
      await AuthService.signUp(
        emailController.text.trim(),
        passController.text.trim(),
        firstNameController.text.trim(),
        lastNameController.text.trim(),
      );
      if (!mounted) return;
      Navigator.pop(context);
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
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                  controller: firstNameController,
                  decoration: const InputDecoration(labelText: "First Name")),
              TextFormField(
                  controller: lastNameController,
                  decoration: const InputDecoration(labelText: "Last Name")),
              TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: "Email")),
              TextFormField(
                  controller: passController,
                  decoration: const InputDecoration(labelText: "Password"),
                  obscureText: true),
              const SizedBox(height: 20),
              if (errorMsg != null)
                Text(errorMsg!, style: const TextStyle(color: Colors.red)),
              loading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: signup, child: const Text("Sign Up")),
            ],
          ),
        ),
      ),
    );
  }
}

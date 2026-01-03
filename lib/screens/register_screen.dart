import 'package:flutter/material.dart';

import '../services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();
  bool loading = false;

  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> doRegister() async {
    final name = nameCtrl.text.trim();
    final email = emailCtrl.text.trim();
    final pass = passCtrl.text;
    final confirm = confirmCtrl.text;

    if (name.isEmpty || email.isEmpty || pass.isEmpty) {
      showMsg("Fill all fields");
      return;
    }
    if (pass.length < 6) {
      showMsg("Password must be at least 6 characters");
      return;
    }
    if (pass != confirm) {
      showMsg("Passwords do not match");
      return;
    }

    setState(() => loading = true);
    try {
      final res = await ApiService.register(name: name, email: email, password: pass);
      if (res["success"] == true) {
        showMsg("Registered! Now login.");
        if (!mounted) return;
        Navigator.pop(context);
      } else {
        showMsg(res["message"] ?? "Register failed");
      }
    } catch (_) {
      showMsg("Network error. Check IP and Wi-Fi.");
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Name")),
            const SizedBox(height: 12),
            TextField(
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: confirmCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Confirm Password"),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : doRegister,
                child: loading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator())
                    : const Text("Register"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

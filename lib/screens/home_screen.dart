import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';
import 'login_screen.dart';
import 'product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final manualCtrl = TextEditingController();
  bool loading = false;
  bool scanning = false;
  bool processingScan = false;
  String userName = "";

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => userName = prefs.getString("user_name") ?? "");
  }

  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("user_id");
    await prefs.remove("user_name");
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  Future<void> searchBarcode(String barcode) async {
    barcode = barcode.trim();
    if (barcode.isEmpty) {
      showMsg("Enter barcode");
      return;
    }

    setState(() => loading = true);
    try {
      final res = await ApiService.getProductByBarcode(barcode);
      if (res["found"] == true) {
        if (!mounted) return;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductScreen(product: res["product"])),
        );
      } else {
        showMsg(res["message"] ?? "Not found");
      }
    } catch (_) {
      showMsg("Network error. Check IP and Wi-Fi.");
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    manualCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home ${userName.isNotEmpty ? "- $userName" : ""}"),
        actions: [
          IconButton(onPressed: logout, icon: const Icon(Icons.logout)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Manual search
            TextField(
              controller: manualCtrl,
              decoration: const InputDecoration(
                labelText: "Enter barcode / QR value",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: loading ? null : () => searchBarcode(manualCtrl.text),
                    child: loading
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator())
                        : const Text("Search"),
                  ),
                ),
                const SizedBox(width: 10),
              ],
            ),

            const SizedBox(height: 16),

            // Scan toggle
            ElevatedButton.icon(
              onPressed: () => setState(() => scanning = !scanning),
              icon: Icon(scanning ? Icons.close : Icons.qr_code_scanner),
              label: Text(scanning ? "Close Camera" : "Scan with Camera"),
            ),

            const SizedBox(height: 12),

            if (scanning)
              SizedBox(
                height: 320,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: MobileScanner(
                    onDetect: (capture) async {
                      if (processingScan) return;

                      final barcodes = capture.barcodes;
                      if (barcodes.isEmpty) return;

                      final raw = barcodes.first.rawValue;
                      if (raw == null || raw.trim().isEmpty) return;

                      processingScan = true;
                      manualCtrl.text = raw.trim();
                      await searchBarcode(raw.trim());
                      processingScan = false;
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

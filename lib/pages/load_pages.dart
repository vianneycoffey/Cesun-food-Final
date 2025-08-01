import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '/views/login_page.dart'; // en lib/pages/
import '/views/home_page.dart'; // en lib/views/
import '/views/registro_page.dart'; // en lib/views/

class LoadPages extends StatefulWidget {
  const LoadPages({super.key});

  @override
  State<LoadPages> createState() => _LoadPagesState();
}

class _LoadPagesState extends State<LoadPages> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4)).then((_) async {
      if (!mounted) return;

      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

      if (isLoggedIn) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/iconocesun.png',
                width: 300,
                height: 300,
                fit: BoxFit.contain,
              ),
              const SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 6,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Cargando...",
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

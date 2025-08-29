import 'dart:async';
import 'package:app_perpustakaan_cendikia/pages/welcome_page.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  double _progress = 0.0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    // loading progress
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (!mounted) return; // jaga kalau widget sudah disposed

      setState(() {
        _progress += 0.02;
        if (_progress >= 1.0) {
          _progress = 1.0;
          _timer.cancel();

          // pindah ke halaman berikutnya
          Future.delayed(const Duration(milliseconds: 300), () {
            if (!mounted) return; // Cek lagi sebelum pakai context
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const WelcomePage()),
            );
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Stack(
        children: [
          // Background
          Image.asset(
            'assets/images/background.png',
            fit: BoxFit.fill,
            width: double.infinity,
            height: double.infinity,
          ),

          // Logo & Loading
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/Logo.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: 200,
                  child: LinearProgressIndicator(
                    value: _progress,
                    backgroundColor: Colors.white.withValues(alpha: 0.3),
                    color: Colors.teal,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 10),
                // Text(
                //   "${(_progress * 100).toInt()}%",
                //   style: const TextStyle(color: Colors.white, fontSize: 16),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Halaman berikutnya
class NextPage extends StatelessWidget {
  const NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Halaman Berikutnya 🚀", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

import 'package:flutter/material.dart';

/// Halaman Manajemen Buku
/// =======================
class ManajemenBukuPage extends StatelessWidget {
  const ManajemenBukuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manajemen Buku"),
        backgroundColor: Colors.orange,
      ),
      body: const Center(
        child: Text(
          "Dalam Pengembangan",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

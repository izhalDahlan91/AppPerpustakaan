import 'package:flutter/material.dart';

/// Halaman Manajemen Buku
/// =======================
class ManajemenAnggotaPage extends StatelessWidget {
  const ManajemenAnggotaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manajemen Anggota"),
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

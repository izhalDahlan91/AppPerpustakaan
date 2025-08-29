import 'package:flutter/material.dart';

class EbookPage extends StatelessWidget {
  const EbookPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> bukuList = [
      {"judul": "Sistem Komputer", "cover": "assets/images/Ebook1.jpg"},
      {"judul": "Pemrograman WEB Pemula", "cover": "assets/images/Ebook2.jpg"},
      {"judul": "Kecerdasan Buatan", "cover": "assets/images/Ebook3.jpg"},
      {"judul": "Basis Data", "cover": "assets/images/Ebook4.jpg"},
      {"judul": "Pemrograman android", "cover": "assets/images/Ebook5.jpg"},
      {
        "judul": "Algoritma & Struktur Data",
        "cover": "assets/images/Ebook6.jpg",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF00695C),
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("Daftar E-Book"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 kolom
          childAspectRatio: 0.75,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: bukuList.length,
        itemBuilder: (context, index) {
          final buku = bukuList[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Buka buku: ${buku["judul"]}")),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.asset(buku["cover"]!, fit: BoxFit.cover),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      buku["judul"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 8,
                      right: 8,
                      bottom: 8,
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Membaca ${buku["judul"]}..."),
                          ),
                        );
                      },
                      icon: const Icon(Icons.menu_book, size: 16),
                      label: const Text("Baca"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 36),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

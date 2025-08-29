import 'package:app_perpustakaan_cendikia/pages/admin/manaj_anggota_page.dart';
import 'package:app_perpustakaan_cendikia/pages/admin/manaj_buku_page.dart';
import 'package:app_perpustakaan_cendikia/pages/welcome_page.dart';
import 'package:app_perpustakaan_cendikia/widgets/menu_icon.dart';
import 'package:flutter/material.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[600],
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: Container(
          color: Colors.orange,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //logo
              Image.asset('assets/images/Logo.png', height: 40, width: 40),
              // nama aplikasi
              const Text(
                'E-PUS CENDIKIA',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
              //profil user/admin
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('images/izhal.jpeg'),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //menu hamburger & Pencarian
              Row(
                children: [
                  //menu hamburger
                  const Icon(Icons.menu, color: Colors.white, size: 40),
                  const SizedBox(width: 10),
                  //Pencarian
                  Expanded(
                    child: SizedBox(
                      height: 35,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Pencarian.....',
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                          suffixIcon: Container(
                            margin: const EdgeInsets.only(
                              right: 5,
                            ), // kasih jarak kecil
                            decoration: const BoxDecoration(
                              color: Colors.teal,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.search,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                          suffixIconConstraints: const BoxConstraints(
                            minHeight: 35,
                            minWidth: 35,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              //id card
              Container(
                margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                alignment: Alignment.center,
                child: Image.asset("Images/IdAdmin.png", height: 150),
              ),

              // Garis Batas
              Center(
                child: Container(
                  width: 150,
                  height: 2,
                  color: Colors.white,
                  margin: const EdgeInsets.symmetric(vertical: 5),
                ),
              ),
              Center(
                child: Container(
                  width: 100,
                  height: 2,
                  color: Colors.white,
                  margin: const EdgeInsets.symmetric(vertical: 5),
                ),
              ),

              // Grid Menu
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),
                child: GridView.count(
                  shrinkWrap: true, // supaya muat di SingleChildScrollView
                  physics:
                      const NeverScrollableScrollPhysics(), // biar scrollnya tidak double
                  crossAxisCount: 3,
                  children: [
                    //manajemen buku
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManajemenBukuPage(),
                          ),
                        );
                      },
                      child: const MenuIcon(
                        icon: Image(
                          image: AssetImage("icons/ManajBuku.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "Manajemen Buku",
                      ),
                    ),

                    // Manajemen Anggota
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManajemenAnggotaPage(),
                          ),
                        );
                      },
                      child: const MenuIcon(
                        icon: Image(
                          image: AssetImage("icons/ManajAnggota.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "Manajemen Anggota",
                      ),
                    ),

                    //Riwayat Peminjam
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManajemenBukuPage(),
                          ),
                        );
                      },
                      child: const MenuIcon(
                        icon: Image(
                          image: AssetImage("icons/RiwayatPeminjam.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "Riwayat Peminjam",
                      ),
                    ),

                    //Verifikasi Pengembalian
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManajemenBukuPage(),
                          ),
                        );
                      },
                      child: const MenuIcon(
                        icon: Image(
                          image: AssetImage("icons/VeriPengembalian.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "Verifikasi Pengembalian",
                      ),
                    ),

                    // stock buku
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManajemenBukuPage(),
                          ),
                        );
                      },
                      child: const MenuIcon(
                        icon: Image(
                          image: AssetImage("icons/StockBuku.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "Stock Buku",
                      ),
                    ),

                    // notifikasi manual
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManajemenBukuPage(),
                          ),
                        );
                      },
                      child: const MenuIcon(
                        icon: Image(
                          image: AssetImage("icons/NotifManual.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "Notifikasi Manual",
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SizedBox(
        height: 70,
        child: BottomNavigationBar(
          backgroundColor: Colors.orange,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          currentIndex: 0,
          onTap: (index) {
            if (index == 2) {
              // Logout diklik
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const WelcomePage(), // halaman Welcome
                ),
              );
            } else if (index == 1) {
              // Home diklik
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const AdminPage()),
              );
            } else if (index == 0) {
              // Setting diklik
              // Tambahkan navigasi ke halaman Setting jika ada
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Setting",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.logout), label: "Log Out"),
          ],
        ),
      ),
    );
  }
}

import 'package:app_perpustakaan_cendikia/pages/admin/manaj_buku_page.dart';
import 'package:app_perpustakaan_cendikia/pages/users/ebook_page.dart';
import 'package:app_perpustakaan_cendikia/pages/welcome_page.dart';
import 'package:app_perpustakaan_cendikia/widgets/menu_icon.dart';
import 'package:flutter/material.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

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
                backgroundImage: AssetImage('icons/man.png'),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //id card
              Container(
                margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                alignment: Alignment.center,
                child: Image.asset("Images/IdAnggota.png", height: 150),
              ),

              // pencarian
              Center(
                child: SizedBox(
                  height: 35,
                  width: 350,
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
                        margin: const EdgeInsets.only(right: 5),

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

              SizedBox(height: 20),

              //grid menu
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  // vertical: 5,
                ),
                child: GridView.count(
                  shrinkWrap: true, // supaya muat di SingleChildScrollView
                  physics:
                      const NeverScrollableScrollPhysics(), // biar scrollnya tidak double
                  crossAxisCount: 3,
                  children: [
                    //Form Peminjaman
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
                          image: AssetImage("icons/FormPeminjaman.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "Form Peminjaman",
                      ),
                    ),

                    //E-Book
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EbookPage(),
                          ),
                        );
                      },
                      child: const MenuIcon(
                        icon: Image(
                          image: AssetImage("icons/KetersediaanBuku.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "E-Book",
                      ),
                    ),

                    //Buku Favorite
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
                          image: AssetImage("icons/BukuFavorite.png"),
                          width: 75,
                          height: 75,
                        ),
                        title: "Buku Favorite",
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 75,
                  // vertical: 5,
                ),
                child: GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    //Notif Pengembalian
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
                        title: "Notifikasi Pengembalian",
                      ),
                    ),

                    //Notif Pengembalian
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
                        title: "History",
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
                MaterialPageRoute(builder: (context) => const UsersPage()),
              );
            } else if (index == 0) {
              // Setting diklik
              // Tambahkan navigasi ke halaman Setting jika ada
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.credit_card),
              label: "Id Card",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.logout), label: "Log Out"),
          ],
        ),
      ),
    );
  }
}

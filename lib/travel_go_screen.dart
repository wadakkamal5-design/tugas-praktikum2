import 'package:flutter/material.dart';
import 'pesan_kamar.dart'; 

class TravelGoScreen extends StatefulWidget {
  const TravelGoScreen({super.key});

  @override
  State<TravelGoScreen> createState() => _TravelGoScreenState();
}

class _TravelGoScreenState extends State<TravelGoScreen> {
  // Variabel untuk melacak menu yang sedang aktif
  int _currentIndex = 1; // Default diset ke 1 (Kamar) karena kode utama Anda menampilkan daftar kamar

  @override
  Widget build(BuildContext context) {
    // List halaman yang akan ditampilkan sesuai menu bottom nav bar
    final List<Widget> pages = [
      const Center(child: Text('Halaman Home', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
      _buildMainContent(context), // Konten utama "Pilihan Kamar" Anda dimasukkan ke sini
      const Center(child: Text('Halaman Prof', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // --- TOMBOL KEMBALI DI SINI ---
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Kembali ke halaman sebelumnya
          },
        ),
        title: const Text(
          'TravelGo',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFF8DE4A7),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      
      // Menampilkan konten berdasarkan menu yang aktif
      body: pages[_currentIndex],

      // Implementasi Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.white24, width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: const Color(0xFF1D273A), // Warna biru dongker gelap sesuai gambar
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withValues(alpha:0.9),
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.home, size: 28),
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.bed, size: 28),
              ),
              label: 'Kamar',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4.0),
                child: Icon(Icons.person_outline, size: 28),
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  // Widget terpisah untuk menampung isi konten utama (Pilihan Kamar) Anda sebelumnya
  Widget _buildMainContent(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity, 
            height: 140,
            decoration: BoxDecoration(
              color: Colors.grey[200],
            ),
            child: Image.asset(
              'assets/Pemandangan.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.landscape, size: 40, color: Colors.grey[600]),
                        const SizedBox(height: 4),
                        const Text(
                          'Background Pemandangan Belum Tersedia',
                          style: TextStyle(color: Color.fromARGB(255, 26, 12, 12), fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 16.0, top: 18.0, right: 16.0, bottom: 8.0),
            child: const Text(
              'Pilihan Kamar',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),

          // 2. DAFTAR KAMAR (Grid 4 Kolom)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.0,
              children: [
                _buildSquareRoomCard(
                  context: context,
                  imagePath: 'assets/kamar1.png',
                  label: 'Deluxe',
                  defaultIcon: Icons.king_bed,
                  harga: 750000,
                  deskripsi: 'Kamar Deluxe menawarkan kenyamanan ekstra dengan kasur King Size, pemandangan kota yang indah, fasilitas bathtub, Wi-Fi super cepat, dan smart TV untuk menemani istirahat Anda.',
                ),
                _buildSquareRoomCard(
                  context: context,
                  imagePath: 'assets/kamar2.png',
                  label: 'Suite',
                  defaultIcon: Icons.king_bed,
                  harga: 1200000,
                  deskripsi: 'Nikmati kemewahan berkelas di kamar Suite. Dilengkapi ruang tamu terpisah, mini bar pribadi, balkon dengan pemandangan langsung ke alam, dan akses premium ke lounge hotel.',
                ),
                _buildSquareRoomCard(
                  context: context,
                  imagePath: 'assets/kamar3.png',
                  label: 'Standar',
                  defaultIcon: Icons.hotel,
                  harga: 350000,
                  deskripsi: 'Pilihan ekonomis terbaik dengan fasilitas lengkap. Kamar Standar dilengkapi dengan AC, kamar mandi dalam, TV kabel, dan air mineral gratis. Cocok untuk para backpacker.',
                ),
                _buildSquareRoomCard(
                  context: context,
                  imagePath: 'assets/kamar4.png',
                  label: 'Keluarga',
                  defaultIcon: Icons.hotel,
                  harga: 950000,
                  deskripsi: 'Didesain khusus untuk momen hangat bersama keluarga. Memiliki 2 kasur Queen Size, ruang yang luas, ramah anak, serta dilengkapi dengan microwave dan kulkas kecil.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSquareRoomCard({
    required BuildContext context,
    required String imagePath,
    required String label,
    required IconData defaultIcon,
    required int harga,
    required String deskripsi,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PesanKamarScreen(
              namaKamar: label,
              imagePath: imagePath,
              harga: harga,
              deskripsi: deskripsi,
              defaultIcon: defaultIcon,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: Image.asset(
                imagePath,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: Center(
                      child: Icon(defaultIcon, size: 30, color: Colors.grey[600]),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 35,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(7)),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 4,
              left: 6,
              right: 6,
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      offset: Offset(0.5, 0.5),
                      blurRadius: 1.0,
                      color: Colors.black,
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
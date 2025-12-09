import 'package:flutter/material.dart';
// Asumsikan HalamanUtamaBaru berada di file 'beranda.dart'
import 'beranda.dart';
import 'main.dart';

class HalamanHasil extends StatelessWidget {
  final String nama;
  final String npm;
  final String alamat;
  final String kelas;
  final String prodi;
  final String gender;
  // final String hp dihapus dari data model

  const HalamanHasil({
    super.key,
    required this.nama,
    required this.npm,
    required this.alamat,
    required this.kelas,
    required this.prodi,
    required this.gender,
    // Parameter hp dihapus dari konstruktor
  });

  // Skema Warna Konsisten: Hijau Sage (Primary Color)
  static const Color primaryColor = Color.fromARGB(
    255,
    90,
    5,
    111,
  ); // Sage Green
  static const Color bgColor = Color(
    0xFFF7F9FC,
  ); // Latar belakang sangat terang

  // Aksen kuning dari main.dart (untuk tombol sekunder)
  static const Color accentColor = Color.fromARGB(255, 193, 175, 9);

  @override
  Widget build(BuildContext context) {
    // Digunakan untuk navigasi kembali ke halaman form utama
    final HalamanUtamaBaru formPage = HalamanUtamaBaru();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text(
          "Data Mahasiswa Tersimpan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryColor, // Sage Green
        elevation: 4,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Kontainer Utama Card
            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // Header Status
                    Icon(
                      Icons.check_circle_outline,
                      size: 60,
                      color: primaryColor, // Sage Green
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Pendaftaran Berhasil!",
                      style: TextStyle(
                        color: primaryColor, // Sage Green
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Divider(thickness: 1, color: Color(0xFFEEEEEE)),
                    const SizedBox(height: 20),

                    // FOTO/Avatar
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: gender == "Pria"
                              ? primaryColor.withOpacity(0.1) // Sage Green
                              : Colors.pink[100],
                          child: Icon(
                            gender == "Pria"
                                ? Icons.face_rounded
                                : Icons.face_3_rounded,
                            size: 45,
                            color: primaryColor, // Sage Green
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Nama dan NPM
                    Text(
                      nama,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      npm,
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color.fromARGB(255, 56, 3, 97),
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // --- DETAIL DATA ---
                    _buildDetailItem(
                      Icons.school_outlined,
                      "Program Studi",
                      prodi,
                    ),
                    _buildDetailItem(Icons.class_outlined, "Kelas", kelas),
                    _buildDetailItem(
                      Icons.wc_outlined,
                      "Jenis Kelamin",
                      gender,
                    ),

                    // Tampilan Alamat (Dibuat item terakhir)
                    _buildDetailItem(
                      Icons.location_on_outlined,
                      "Alamat Domisili",
                      alamat,
                      isLast: true,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 🎯 TOMBOL INPUT BARU (Menggantikan FloatingActionButton)
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor, // Sage Green
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => formPage),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.add_rounded, color: Colors.white),
                label: const Text(
                  "INPUT DATA BARU",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Tombol Kembali ke Beranda (Sekunder)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: accentColor,
                    width: 1.5,
                  ), // Aksen Kuning
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
                  // Navigasi ke WelcomePage (main.dart)
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WelcomePage(),
                    ),
                    (route) => false,
                  );
                },
                child: Text(
                  "Kembali ke Menu Utama",
                  style: TextStyle(
                    color: accentColor, // Aksen Kuning
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
      // FloatingActionButton dihilangkan, diganti dengan ElevatedButton di body
      // floatingActionButton: null,
    );
  }

  // Widget Pembantu Detail Item
  Widget _buildDetailItem(
    IconData icon,
    String label,
    String value, {
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1), // Sage Green
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: primaryColor, size: 22), // Sage Green
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color.fromARGB(255, 67, 4, 104),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

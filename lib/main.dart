import 'package:flutter/material.dart';
import 'beranda.dart'; // Halaman form (HalamanUtamaBaru)

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Skema Warna Konsisten (Sage Green)
  final Color primaryColor = const Color.fromARGB(
    255,
    158,
    5,
    178,
  ); // Sage Green
  final Color accentColor = const Color.fromARGB(
    255,
    233,
    168,
    4,
  ); // Aksen kuning

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Form Data Mahasiswa',
      theme: ThemeData(
        // Menggunakan tema konsisten dengan Sage Green
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: primaryColor,
          onPrimary: Colors.white,
          secondary: accentColor,
          onSecondary: Colors.black,
          error: Colors.red,
          onError: Colors.white,
          surface: Colors.white,
          onSurface: Colors.black,
          background: const Color(0xFFF7F9FC),
          onBackground: Colors.black,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto', // Font bersih dan modern
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Definisi warna yang digunakan dari Theme
    final Color primaryColor = Theme.of(
      context,
    ).colorScheme.primary; // Sage Green
    final Color accentColor = Theme.of(context).colorScheme.secondary; // Kuning
    final Color bgColor = Theme.of(context).colorScheme.background; // F7F9FC

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        // Menggunakan SafeArea agar konten tidak terpotong status bar
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- LOGO/ILLUSTRASI ---
              // Logo ditampilkan lebih besar dengan bayangan minimalis yang kuat dari warna aksen
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: accentColor.withOpacity(0.6),
                      blurRadius: 30, // Bayangan lebih menyebar
                      offset: const Offset(0, 15),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/image/upgris_logo.png',
                    width: 160, // Lebih besar
                    height: 160,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // --- JUDUL UTAMA ---
              Text(
                "Selamat Datang",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900, // Sangat Tebal
                  color: primaryColor.withOpacity(0.9),
                ),
              ),
              const SizedBox(height: 10),

              // --- SUB JUDUL ---
              Text(
                "Sistem Input Data Mahasiswa",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 80),

              // --- TOMBOL UTAMA ---
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HalamanUtamaBaru(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15), // Sudut sedang
                    ),
                    elevation: 10,
                    shadowColor: primaryColor.withOpacity(0.5),
                  ),
                  icon: const Icon(
                    Icons.school_outlined, // Ikon lebih relevan
                    color: Colors.white,
                    size: 24,
                  ),
                  label: const Text(
                    "MULAI PENDAFTARAN",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Tombol Sekunder (Flat/Text Button)
              TextButton(
                onPressed: () {
                  // Aksi sekunder
                },
                child: Text(
                  "Lupakan dan Keluar",
                  style: TextStyle(
                    color: accentColor.withOpacity(
                      0.9,
                    ), // Warna kontras (kuning)
                    fontWeight: FontWeight.bold,
                    decoration:
                        TextDecoration.underline, // Tambahkan garis bawah
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

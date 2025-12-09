import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'hasil.dart';
import 'main.dart'; // untuk tombol kembali ke menu utama

class HalamanUtamaBaru extends StatefulWidget {
  const HalamanUtamaBaru({super.key});

  @override
  State<HalamanUtamaBaru> createState() => _HalamanUtamaBaruState();
}

class _HalamanUtamaBaruState extends State<HalamanUtamaBaru> {
  // --- Data Controller & List ---
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _npmController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  // final TextEditingController _hpController telah dihapus

  final List<String> _kelasList = ['A', 'B', 'C', 'D', 'E'];
  final List<String> _prodiList = [
    'Informatika',
    'Sipil',
    'Mesin',
    'Elektro',
    'Teknologi Pangan',
  ];

  String? _selectedKelas;
  String? _selectedProdi;
  String _gender = "Pria";

  // Warna Konsisten: Hijau Sage (Primary Color)
  final Color primaryColor = const Color.fromARGB(255, 86, 2, 88); // Sage Green
  final Color bgColor = const Color.fromARGB(
    255,
    231,
    181,
    2,
  ); // Latar belakang sangat terang

  @override
  void dispose() {
    _namaController.dispose();
    _npmController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  // --- Logika Submit ---
  void _submitData() {
    if (_namaController.text.isEmpty || _npmController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Nama dan NPM wajib diisi!"),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    if (int.tryParse(_npmController.text) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("NPM harus berupa angka!"),
          backgroundColor: Colors.orangeAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    // Mengirim data (tanpa 'hp')
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HalamanHasil(
          nama: _namaController.text,
          npm: _npmController.text,
          alamat: _alamatController.text.isEmpty ? "-" : _alamatController.text,
          kelas: _selectedKelas ?? '-',
          prodi: _selectedProdi ?? '-',
          gender: _gender,
          // Parameter 'hp' DIHAPUS
        ),
      ),
    );
  }

  // --- Widget build ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text(
          "Form Data Mahasiswa",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryColor, // Sage Green
        elevation: 4,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),

        // 🔙 TOMBOL KEMBALI KE MENU UTAMA
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              // Asumsi WelcomePage ada di main.dart
              MaterialPageRoute(builder: (_) => const WelcomePage()),
            );
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Center(
                    child: Icon(
                      Icons.description_outlined,
                      size: 50,
                      color: primaryColor, // Sage Green
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Center(
                    child: Text(
                      "Lengkapi data diri Anda",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Divider(height: 30),

                  // Identitas Diri
                  Text(
                    "Identitas Diri",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryColor, // Sage Green
                    ),
                  ),
                  const SizedBox(height: 15),

                  _customTextField(
                    controller: _namaController,
                    label: "Nama Lengkap *",
                    icon: Icons.person_outline,
                    useOutline: true,
                  ),
                  const SizedBox(height: 16),

                  _customTextField(
                    controller: _npmController,
                    label: "NPM *",
                    icon: Icons.badge_outlined,
                    isNumber: true,
                    maxLength: 10,
                    useOutline: true,
                  ),
                  const SizedBox(height: 16),

                  _customTextField(
                    controller: _alamatController,
                    label: "Alamat Domisili (Opsional)",
                    icon: Icons.home_outlined,
                    maxLines: 2,
                    useOutline: true,
                  ),

                  const SizedBox(height: 30),

                  // Data Akademik
                  Text(
                    "Data Akademik",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: primaryColor, // Sage Green
                    ),
                  ),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: _customDropdown(
                          hint: "Kelas (Pilih)",
                          value: _selectedKelas,
                          items: _kelasList,
                          icon: Icons.class_outlined,
                          onChanged: (val) =>
                              setState(() => _selectedKelas = val),
                          useOutline: true,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _customDropdown(
                          hint: "Prodi (Pilih)",
                          value: _selectedProdi,
                          items: _prodiList,
                          icon: Icons.school_outlined,
                          onChanged: (val) =>
                              setState(() => _selectedProdi = val),
                          useOutline: true,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Jenis Kelamin
                  const Text(
                    "Jenis Kelamin",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: _genderCard(
                          label: "Pria",
                          icon: Icons.male_rounded,
                          isSelected: _gender == "Pria",
                          onTap: () => setState(() => _gender = "Pria"),
                          selectedColor: primaryColor, // Sage Green
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _genderCard(
                          label: "Wanita",
                          icon: Icons.female_rounded,
                          isSelected: _gender == "Wanita",
                          onTap: () => setState(() => _gender = "Wanita"),
                          selectedColor: primaryColor, // Sage Green
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Tombol Simpan
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _submitData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor, // Sage Green
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        "SIMPAN DATA",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 2, 199, 217),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // WIDGET CUSTOM DENGAN STYLING SAGE GREEN ------------------------------

  Widget _customTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isNumber = false,
    int? maxLength,
    int maxLines = 1,
    bool useOutline = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      maxLength: maxLength,
      inputFormatters: isNumber
          ? <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly]
          : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: primaryColor), // Sage Green
        labelStyle: TextStyle(color: primaryColor.withOpacity(0.8)),

        border: useOutline
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: primaryColor, // Sage Green
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Colors.white,
        counterText: (maxLength != null) ? "" : null,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 20,
        ),
      ),
    );
  }

  Widget _customDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required IconData icon,
    bool useOutline = false,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: primaryColor), // Sage Green

        border: useOutline
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
            color: primaryColor, // Sage Green
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      ),
      hint: Text(hint),
      isExpanded: true,
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }

  Widget _genderCard({
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    required Color selectedColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : Colors.white, // Sage Green
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? selectedColor : Colors.grey.shade300,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? selectedColor.withOpacity(0.3)
                  : Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 30,
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

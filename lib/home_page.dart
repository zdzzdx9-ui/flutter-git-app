import 'package:flutter/material.dart';

// Halaman Kedua aplikasi
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Memberikan warna latar belakang hijau toska muda agar berbeda dari layar pertama
      backgroundColor: Colors.teal[50],
      
      // Bagian atas aplikasi (Header)
      appBar: AppBar(
        title: const Text(
          'Second Screen',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo, // Warna AppBar diubah menjadi hijau toska
        foregroundColor: Colors.white, // Warna teks dan ikon bawaan menjadi putih
        centerTitle: true,
      ),
      
      // Bagian tengah layar aplikasi
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.arrow_back_ios_new), // Menambahkan ikon panah kembali
          label: const Text(
            'Go back to First Screen',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          
          // Modifikasi gaya tombol
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 197, 248, 12), // Warna tombol menjadi pink terang
            foregroundColor: Colors.white, // Warna tulisan di dalam tombol menjadi putih
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // Sudut tombol bulat
            ),
            elevation: 5,
          ),
          
          // Aksi ketika tombol ditekan
          onPressed: () {
            // Menutup layar saat ini dan kembali ke Halaman Pertama
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
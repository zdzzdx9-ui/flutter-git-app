import 'package:flutter/material.dart';
import 'home_page.dart'; // Mengimpor file kedua agar Halaman Pertama mengenali HomePage

// Fungsi utama yang pertama kali dijalankan oleh aplikasi
void main() {
  runApp(const MyApp());
}

// Widget dasar untuk mengatur tema dan konfigurasi awal aplikasi
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan pita "DEBUG" merah di pojok kanan atas
      title: 'Navigation App',
      theme: ThemeData(
        // Mengatur tema warna utama aplikasi menjadi warna Nila (Indigo)
        primarySwatch: Colors.indigo,
      ),
      home: const FirstScreen(),
    );
  }
}

// Halaman Pertama aplikasi
class FirstScreen extends StatelessWidget {
  const FirstScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Memberikan warna latar belakang biru muda pada layar
      backgroundColor: Colors.lightBlue[50],
      
      // Bagian atas aplikasi (Header)
      appBar: AppBar(
        title: const Text(
          'First Screen',
          style: TextStyle(fontWeight: FontWeight.bold), // Membuat teks judul menjadi tebal
        ),
        backgroundColor: Colors.indigo, // Warna latar belakang AppBar
        foregroundColor: Colors.white, // Warna teks di dalam AppBar menjadi putih
        centerTitle: true, // Membuat posisi teks judul berada di tengah
      ),
      
      // Bagian tengah layar aplikasi
      body: Center(
        // Menggunakan ElevatedButton dengan ikon agar lebih menarik
        child: ElevatedButton.icon(
          icon: const Icon(Icons.rocket_launch), // Menambahkan ikon roket
          label: const Text(
            'Go to Second Screen',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          
          // Modifikasi gaya tombol (warna, bentuk, dan jarak)
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 21, 255, 0), // Mengubah warna tombol menjadi oranye
            foregroundColor: Colors.white, // Mengubah warna teks tombol menjadi putih
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15), // Memperbesar ukuran tombol
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // Membuat sudut tombol menjadi bulat melengkung
            ),
            elevation: 5, // Memberikan efek bayangan pada tombol
          ),
          
          // Aksi yang terjadi ketika tombol ditekan
          onPressed: () {
            // Navigasi berpindah ke Halaman Kedua (HomePage)
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
            );
          },
        ),
      ),
    );
  }
}
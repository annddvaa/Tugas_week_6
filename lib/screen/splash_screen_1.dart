import 'package:flutter/material.dart';

class SplashScreen1 extends StatelessWidget {
  const SplashScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // 🔹 Bungkus body dengan Center supaya semua isi ada di tengah layar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // posisi tengah vertikal
          children: [
            // 🔸 Gambar bulat di tengah
            Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.amber, // warna latar belakang bulat
                image: DecorationImage(
                  image: AssetImage('assets/images/foto1.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 30), // jarak bawah

            // 🔸 Teks contoh di bawah gambar
            const Text(
              'Selamat Datang!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

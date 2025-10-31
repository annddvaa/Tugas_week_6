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
              'Welcome',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            // 🔹 Tambahkan jarak antara title dan subtitle
            const SizedBox(height: 10),
            // 🔹 Subtitle
            const Text(
              'Forgot to bring your wallet when you are shopping?',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center, // posisi tengah vertikal

              children: [
                //bulet 1
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF84a98c), // warna terang
                  ),
                ),
                const SizedBox(width: 10),
                //bulet 2
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFedede9), // warna terang
                  ),
                ),
                const SizedBox(width: 10),
                //bulet 3
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFedede9), // warna terang
                  ),
                ),
                const SizedBox(width: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

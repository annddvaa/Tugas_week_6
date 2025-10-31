import 'package:flutter/material.dart';
import 'package:flutter_application_1/screen/login/login.dart';

class SplashScreen3 extends StatelessWidget {
  const SplashScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // 🔹 Semua isi di tengah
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
                  image: AssetImage('assets/images/foto3.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 🔸 Title
            const Text(
              'Welcome 3',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

            // 🔸 Subtitle
            const Text(
              'Forgot to bring your wallet when you are shopping?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // 🔸 Bullet indikator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Bullet 1 (aktif)
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFedede9), // warna terang
                  ),
                ),
                const SizedBox(width: 10),

                // Bullet 2
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFedede9), // warna redup
                  ),
                ),
                const SizedBox(width: 10),

                // Bullet 3
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF84A98C), // warna redup
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // 🔹 Tombol Continue (dibawah Row)
            Container(
              margin: EdgeInsets.only(left: 40, right: 40),
              child: SizedBox(
                height: 40,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: nanti diarahkan ke halaman berikutnya
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF84A98C),
                  ),
                  child: Text(
                    "Continue",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

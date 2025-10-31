import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          // 🔹 Membungkus seluruh isi agar berada di tengah layar
          child: Container(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 80),

                // 🔸 Icon di tengah
                const Icon(Icons.lock_outline, size: 80, color: Colors.green),

                const SizedBox(height: 20),

                // 🔸 Text Title
                const Text(
                  'Welcome',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 10),

                // 🔸 Subtitle
                const Text(
                  'Silakan login untuk melanjutkan',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.green),
                ),

                const SizedBox(height: 30),

                // 🔹 TextField Input Email
                TextField(
                  keyboardType:
                      TextInputType.emailAddress, // keyboard khusus email
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Masukkan email anda',
                    prefixIcon: const Icon(Icons.email_outlined),

                    // 🔹 Border default
                    border: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                    ),

                    // 🟢 Border saat state NORMAL (belum diklik)
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(
                        color: Colors.grey[300]!, // warna abu untuk normal
                        width: 1.2,
                      ),
                    ),

                    // 🔵 Border saat state FOCUS (sudah diklik)
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(
                        color: Colors.blue[700]!, // warna hijau saat fokus
                        width: 1.8,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // 🔹 Input Password
                TextField(
                  obscureText: true, // 🟢 Menyembunyikan teks
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Masukkan password anda',
                    prefixIcon: Icon(Icons.lock_outline),
                    suffixIcon: Icon(
                      Icons.visibility_off,
                    ), // ikon mata di kanan
                    // 🔹 Border default
                    border: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                    ),

                    // 🟢 Border saat state NORMAL (belum diklik)
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(
                        color: Colors.grey[300]!, // warna abu untuk normal
                        width: 1.2,
                      ),
                    ),

                    // 🔵 Border saat state FOCUS (sudah diklik)
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(
                        color: Colors.blue[700]!, // warna hijau saat fokus
                        width: 1.8,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                // 🔹 Teks "Lupa Password?" di sebelah kanan
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Lupa Password?',
                      style: TextStyle(color: Colors.blue[700], fontSize: 14),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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
                const SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.only(left: 5, right: 5),
                  child: SizedBox(
                    height: 40,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: nanti diarahkan ke halaman berikutnya
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF84A98C),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                // 🔹 Garis “atau”
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.grey[300],
                        thickness: 1,
                        endIndent: 10,
                      ),
                    ),
                    Text("atau", style: TextStyle(color: Colors.grey[600])),
                    Expanded(
                      child: Divider(
                        color: Colors.grey[300],
                        thickness: 1,
                        indent: 10,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // 🔹 Tombol Login Google (pakai Icon bawaan)
                SizedBox(
                  width: double.infinity, // 👉 Biar lebarnya penuh
                  height: 40, // opsional, biar konsisten tinggi
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.g_mobiledata,
                      color: Colors.grey,
                      size: 30,
                    ),
                    label: Text(
                      'Login dengan Google',
                      style: TextStyle(color: Colors.grey, fontSize: 18),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: const BorderSide(color: Colors.grey),
                    ),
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

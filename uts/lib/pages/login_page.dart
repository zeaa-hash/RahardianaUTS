import 'package:flutter/material.dart';

// ===============================================
// Halaman 1: Halaman Login (Versi dengan Validasi)
// ===============================================

// Diubah menjadi StatefulWidget untuk mengelola controller
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // 1. Buat TextEditingController
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 2. Buat fungsi untuk validasi
  void _login() {
    String email = _emailController.text;
    String password = _passwordController.text;

    // 3. Cek apakah salah satu field kosong
    if (email.isEmpty || password.isEmpty) {
      // Jika kosong, tampilkan SnackBar (pesan di bawah layar)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email dan Password tidak boleh kosong!'),
          backgroundColor: Color.fromARGB(255, 217, 92, 241),
        ),
      );
    } else {
      // Jika tidak kosong, lanjutkan ke dashboard
      // (B.5) Menggunakan Navigator untuk pindah halaman
      Navigator.pushReplacementNamed(context, '/dashboard');
    }
  }

  // 4. Jangan lupa dispose controller saat widget tidak digunakan
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // Bungkus dengan SingleChildScrollView agar tidak overflow saat keyboard muncul
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 3. Gambar (Logo Dummy)
              // (B.2) Komponen Gambar
              FlutterLogo(size: 100),
              const SizedBox(height: 32),

              // 1. Text Judul
              // (B.1) Komponen Text
              Text(
                'Welcome To My Personality',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              // 2. Text Deskripsi
              Text(
                'Sign to see more >_<.',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // 4. TextField Email/Username
              TextField(
                controller: _emailController, // 5. Tautkan controller
                decoration: const InputDecoration(
                  labelText: 'Email / Username',
                  // (B.3) Komponen Icon
                  prefixIcon: Icon(Icons.person_outline),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // 4. TextField Password
              TextField(
                controller: _passwordController, // 5. Tautkan controller
                obscureText: true, // Menyembunyikan teks password
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 16),

              // 5. Tombol Login
              ElevatedButton(
                onPressed: _login, // 6. Panggil fungsi _login saat ditekan
                child: const Text('LOGIN'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

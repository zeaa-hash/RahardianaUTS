import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. AppBar
      appBar: AppBar(
        title: const Text('Rahardianas page'),
        backgroundColor: const Color.fromARGB(255, 215, 90, 231),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              // Aksi untuk notifikasi
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            // (B.4) Menggunakan Column
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 2. Header Text Nama User
                Text(
                  '“Hey, Rahardiana! ✨ Siap menaklukkan hari ini? Let’s go!”',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // 3. Gambar/Banner
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  // Ganti menjadi Image.asset
                  child: Image.asset(
                    'assets/dashboard.jpg',
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 50),

                Text(
                  'Menu Utama',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),

                // 4. Tampilkan menu dalam bentuk Row
                // (B.4) Menggunakan Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // 5. Item Menu Profil (dengan Navigator)
                    _buildMenuItem(
                      context,
                      icon: Icons.person_search_rounded,
                      label: 'Profil',
                      onTap: () {
                        // (B.5) Pindah ke Halaman Profil
                        Navigator.pushNamed(context, '/profile');
                      },
                    ),
                    // 5. Item Menu Data
                    _buildMenuItem(
                      context,
                      icon: Icons.list_alt_rounded,
                      label: 'Data',
                      onTap: () {
                        // Aksi klik Data
                      },
                    ),
                    // 5. Item Menu Pengaturan
                    _buildMenuItem(
                      context,
                      icon: Icons.settings_rounded,
                      label: 'Pengaturan',
                      onTap: () {
                        // Aksi klik Pengaturan
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget untuk membuat item menu
  // (B.1, B.3, B.4) Menggunakan Icon, Text, Column
  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 40, color: Theme.of(context).primaryColor),
            const SizedBox(height: 8),
            Text(label),
          ],
        ),
      ),
    );
  }
}

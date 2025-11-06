import 'package:flutter/material.dart';

// ===============================================
// Halaman 3: Halaman Profil
// ===============================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: const Color.fromARGB(255, 222, 158, 240),
        foregroundColor: const Color.fromARGB(255, 236, 189, 236),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        // 3. Tampilkan data dalam Column
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            // 1. Foto / Avatar
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: const Color.fromARGB(255, 224, 181, 181),
                backgroundImage: const AssetImage('assets/images/avatar.jpg'),
              ),
            ),

            // 2. Text Nama, NIM, Email
            Center(
              child: Text(
                'Rahardiana Fauziatun Nufus.',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'NIM / ID: 23670110',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: Colors.grey[800]),
              ),
            ),
            const SizedBox(height: 4),
            Center(
              child: Text(
                'raharnufus@email.com',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color.fromARGB(255, 211, 128, 231),
                ),
              ),
            ),
            const Divider(height: 40, thickness: 1),

            // 4. Row kecil untuk info lain
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildProfileInfo('Study Program', 'Informatics'),
                _buildProfileInfo('Semester', '5'),
              ],
            ),

            const Spacer(), // Mendorong tombol ke bagian bawah
            // 5. Tombol Kembali ke Dashboard
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[700], // Warna beda untuk kembali
              ),
              onPressed: () {
                // (B.5) Menggunakan Navigator.pop untuk kembali
                Navigator.pop(context);
              },
              child: const Text('Kembali ke Dashboard'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Helper widget untuk info di profil

  Widget _buildProfileInfo(String label, String value) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}

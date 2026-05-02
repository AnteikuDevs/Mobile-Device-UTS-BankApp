import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'splash_screen.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const Text(
          'Profil Saya',
          style: TextStyle(
            color: AppColors.textDarkColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.lightPrimary, width: 3),
              ),
              child: const CircleAvatar(
                radius: 48,
                backgroundColor: AppColors.secondary,
                child: Icon(Icons.person, size: 52, color: AppColors.primary),
              ),
            ),

            const SizedBox(height: 14),

            const Text(
              'Teguh Sugiarto',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textDarkColor,
              ),
            ),
            const Text(
              'teguhsugiarto.webdev@gmail.com',
              style: TextStyle(fontSize: 13, color: AppColors.darkSecondary),
            ),

            const SizedBox(height: 28),

            _itemMenuProfil(
              Icons.account_circle_outlined,
              'Edit Profil',
              () {},
            ),
            _itemMenuProfil(Icons.lock_outline, 'Ubah Password', () {}),
            _itemMenuProfil(
              Icons.notifications_outlined,
              'Pengaturan Notifikasi',
              () {},
            ),
            _itemMenuProfil(Icons.help_outline, 'Bantuan', () {}),
            _itemMenuProfil(Icons.info_outline, 'Tentang Aplikasi', () {}),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SplashScreen(),
                    ),
                    (route) => false, // hapus semua riwayat navigasi
                  );
                },
                icon: const Icon(Icons.logout, color: AppColors.danger),
                label: const Text(
                  'Keluar',
                  style: TextStyle(
                    color: AppColors.danger,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.danger),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemMenuProfil(IconData icon, String label, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        title: Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: AppColors.textDarkColor,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: AppColors.darkSecondary,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}

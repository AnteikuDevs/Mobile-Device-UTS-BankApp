import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class NotifikasiScreen extends StatelessWidget {
  const NotifikasiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const Text(
          'Notifikasi',
          style: TextStyle(
            color: AppColors.textDarkColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _itemNotifikasi(
            icon: Icons.arrow_downward,
            warna: AppColors.success,
            judul: 'Transfer Masuk',
            isi: 'Anda menerima transfer Rp 500.000 dari Ayah.',
            waktu: '2 jam lalu',
          ),
          _itemNotifikasi(
            icon: Icons.shopping_bag_outlined,
            warna: AppColors.lightPrimary,
            judul: 'Transaksi Berhasil',
            isi: 'Pembayaran Rp 150.000 untuk Belanja Online berhasil.',
            waktu: '5 jam lalu',
          ),
          _itemNotifikasi(
            icon: Icons.security,
            warna: Colors.orange,
            judul: 'Keamanan Akun',
            isi: 'Login baru terdeteksi dari perangkat Android.',
            waktu: 'Kemarin',
          ),
          _itemNotifikasi(
            icon: Icons.campaign_outlined,
            warna: AppColors.primary,
            judul: 'Promo Spesial!',
            isi: 'Dapatkan cashback 10% untuk transaksi hari ini.',
            waktu: '2 hari lalu',
          ),
        ],
      ),
    );
  }

  Widget _itemNotifikasi({
    required IconData icon,
    required Color warna,
    required String judul,
    required String isi,
    required String waktu,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: warna.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: warna, size: 22),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      judul,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.textDarkColor,
                      ),
                    ),
                    Text(
                      waktu,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.darkSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  isi,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.darkSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

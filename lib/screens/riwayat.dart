import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: const Text(
          'Riwayat Transaksi',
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
          _labelTanggal('Hari Ini'),
          _itemRiwayat(
            Icons.shopping_bag_outlined,
            'Belanja Online',
            '- Rp 150.000',
            '10:30',
            false,
          ),
          _itemRiwayat(
            Icons.arrow_downward,
            'Transfer Masuk',
            '+ Rp 500.000',
            '08:15',
            true,
          ),
          _labelTanggal('Kemarin'),
          _itemRiwayat(
            Icons.restaurant_outlined,
            'Makan Siang',
            '- Rp 45.000',
            '12:00',
            false,
          ),
          _itemRiwayat(
            Icons.local_gas_station,
            'Beli Bensin',
            '- Rp 100.000',
            '09:20',
            false,
          ),
          _labelTanggal('2 Hari Lalu'),
          _itemRiwayat(
            Icons.movie_outlined,
            'Nonton Bioskop',
            '- Rp 75.000',
            '19:30',
            false,
          ),
          _itemRiwayat(
            Icons.phone_android,
            'Beli Pulsa',
            '- Rp 50.000',
            '11:00',
            false,
          ),
        ],
      ),
    );
  }

  Widget _labelTanggal(String tanggal) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 6),
      child: Text(
        tanggal,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.darkSecondary,
        ),
      ),
    );
  }

  Widget _itemRiwayat(
    IconData icon,
    String nama,
    String jumlah,
    String waktu,
    bool ismasuk,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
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
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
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
          ),
          Text(
            jumlah,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: ismasuk ? AppColors.success : AppColors.danger,
            ),
          ),
        ],
      ),
    );
  }
}

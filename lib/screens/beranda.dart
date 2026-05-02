import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class BerandaScreen extends StatelessWidget {
  const BerandaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildKartuSaldo(),
              const SizedBox(height: 24),
              _buildJudulSection('Menu Cepat'),
              const SizedBox(height: 14),
              _buildMenuCepat(),
              const SizedBox(height: 24),
              _buildJudulSection('Transaksi Terbaru'),
              const SizedBox(height: 14),
              _buildDaftarTransaksi(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, Teguh 👋',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDarkColor,
              ),
            ),
            Text(
              'Selamat datang kembali',
              style: TextStyle(fontSize: 13, color: AppColors.darkSecondary),
            ),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.secondary,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.lightPrimary, width: 1.5),
          ),
          child: const CircleAvatar(
            radius: 22,
            backgroundColor: Colors.transparent,
            child: Icon(Icons.person, color: AppColors.primary),
          ),
        ),
      ],
    );
  }

  Widget _buildKartuSaldo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Saldo',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 6),
          const Text(
            'Rp 12.500.000',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _infoSaldo(Icons.arrow_downward, 'Masuk', 'Rp 5.000.000'),
              const SizedBox(width: 28),
              _infoSaldo(Icons.arrow_upward, 'Keluar', 'Rp 2.300.000'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoSaldo(IconData icon, String label, String nilai) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 16),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
            Text(
              nilai,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildJudulSection(String judul) {
    return Text(
      judul,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.textDarkColor,
      ),
    );
  }

  Widget _buildMenuCepat() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _itemMenu(Icons.send_rounded, 'Transfer'),
        _itemMenu(Icons.add_card, 'Top Up'),
        _itemMenu(Icons.phone_android, 'Pulsa'),
        _itemMenu(Icons.more_horiz, 'Lainnya'),
      ],
    );
  }

  Widget _itemMenu(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: AppColors.primary, size: 28),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.darkSecondary),
        ),
      ],
    );
  }

  Widget _buildDaftarTransaksi() {
    return Column(
      children: [
        _itemTransaksi(
          icon: Icons.shopping_bag_outlined,
          nama: 'Belanja Online',
          waktu: '2 jam lalu',
          jumlah: '- Rp 150.000',
          ismasuk: false,
        ),
        _itemTransaksi(
          icon: Icons.arrow_downward,
          nama: 'Transfer Masuk',
          waktu: 'Kemarin',
          jumlah: '+ Rp 500.000',
          ismasuk: true,
        ),
        _itemTransaksi(
          icon: Icons.restaurant_outlined,
          nama: 'Makan Siang',
          waktu: '2 hari lalu',
          jumlah: '- Rp 45.000',
          ismasuk: false,
        ),
        _itemTransaksi(
          icon: Icons.phone_android,
          nama: 'Pulsa',
          waktu: 'Kemarin',
          jumlah: '- Rp 15.000',
          ismasuk: false,
        ),
      ],
    );
  }

  Widget _itemTransaksi({
    required IconData icon,
    required String nama,
    required String waktu,
    required String jumlah,
    required bool ismasuk,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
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
                const SizedBox(height: 2),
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

import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'main_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildLogo(),
                    const SizedBox(height: 24),
                    _buildNamaAplikasi(),
                    const SizedBox(height: 8),
                    _buildGarisBawah(),
                  ],
                ),
              ),

              Expanded(
                flex: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTeksSelamatDatang(),
                    const SizedBox(height: 12),
                    _buildDeskripsi(),
                    const SizedBox(height: 24),
                    _buildFiturUnggulan(),
                  ],
                ),
              ),

              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [_buildTombolMasuk(context)],
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        color: AppColors.secondary,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.lightPrimary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Icon(
        Icons.account_balance_wallet,
        size: 55,
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildNamaAplikasi() {
    return const Text(
      'DompetKu',
      style: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: AppColors.textDarkColor,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildGarisBawah() {
    return Container(
      width: 50,
      height: 4,
      decoration: BoxDecoration(
        color: AppColors.lightPrimary,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildTeksSelamatDatang() {
    return const Text(
      'Selamat Datang',
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.textDarkColor,
      ),
    );
  }

  Widget _buildDeskripsi() {
    return const Text(
      'Kelola keuangan Anda dengan mudah,\ncepat, dan aman bersama DompetKu.',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 15,
        color: AppColors.darkSecondary,
        height: 1.6,
      ),
    );
  }

  Widget _buildFiturUnggulan() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _itemFitur(Icons.security, 'Aman'),
        const SizedBox(width: 28),
        _itemFitur(Icons.flash_on, 'Cepat'),
        const SizedBox(width: 28),
        _itemFitur(Icons.bar_chart, 'Terencana'),
      ],
    );
  }

  Widget _itemFitur(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary, size: 22),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.darkSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildTombolMasuk(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 4,
          shadowColor: AppColors.lightPrimary.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Masuk ke Aplikasi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}

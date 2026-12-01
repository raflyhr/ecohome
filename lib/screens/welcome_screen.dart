import 'package:flutter/material.dart';
import 'package:ecohome/screens/login_screen.dart';
import 'package:ecohome/theme/app_colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _goToLogin(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const LoginScreen(),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 260),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0.6, -0.5),
            radius: 1.0,
            colors: [
              AppColors.pillBackground.withValues(alpha: 0.6),
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 34,
                      decoration: BoxDecoration(
                        color: AppColors.pillBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(
                        Icons.eco_rounded,
                        size: 20,
                        color: AppColors.darkGreen,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Echo Home',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 17.5,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 44),
                const Text(
                  'Smart Living,\nBetter Tomorrow.',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 32,
                    height: 1.19,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Pantau kualitas udara, cahaya, dan suhu kamar secara real-time sekaligus menghemat energi untuk lingkungan yang lebih baik.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                    height: 1.68,
                  ),
                ),
                const SizedBox(height: 26),
                const Row(
                  children: [
                    Expanded(
                      child: _PreviewMetricCard(
                        value: '28.4',
                        unit: '°C',
                        label: 'Suhu',
                        valueColor: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _PreviewMetricCard(
                        value: '680',
                        unit: 'ADC',
                        label: 'Aman',
                        valueColor: AppColors.accentGreen,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _PreviewMetricCard(
                        value: 'ON',
                        label: 'Lampu',
                        valueColor: AppColors.darkGreen,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => _goToLogin(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Sudah punya akun?',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () => _goToLogin(context),
                      child: const Text(
                        'Masuk',
                        style: TextStyle(
                          color: AppColors.darkGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PreviewMetricCard extends StatelessWidget {
  const _PreviewMetricCard({
    required this.value,
    required this.label,
    required this.valueColor,
    this.unit,
  });

  final String value;
  final String? unit;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 16,
                ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 2),
                Text(
                  unit!,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 9.5,
            ),
          ),
        ],
      ),
    );
  }
}

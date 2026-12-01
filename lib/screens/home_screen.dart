import 'package:flutter/material.dart';
import 'package:ecohome/screens/ai_screen.dart';
import 'package:ecohome/screens/devices_screen.dart';
import 'package:ecohome/screens/profile_screen.dart';
import 'package:ecohome/services/sensor_service.dart';
import 'package:ecohome/theme/app_colors.dart';
import 'package:ecohome/widgets/sparkline_chart.dart';

class EcoHomeShell extends StatefulWidget {
  const EcoHomeShell({super.key});

  @override
  State<EcoHomeShell> createState() => _EcoHomeShellState();
}

class _EcoHomeShellState extends State<EcoHomeShell> {
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: IndexedStack(
                index: _selectedNavIndex,
                children: const [
                  EcoHomeDashboard(),
                  DevicesScreen(),
                  AiScreen(),
                  ProfileScreen(),
                ],
              ),
            ),
            _buildBottomNavBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    const items = [
      (icon: Icons.home_rounded, label: 'Home'),
      (icon: Icons.devices_other_rounded, label: 'Perangkat'),
      (icon: Icons.auto_awesome_rounded, label: 'AI'),
      (icon: Icons.person_outline_rounded, label: 'Profil'),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
      child: Container(
        height: 60,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x141F4E3A),
              blurRadius: 28,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: List.generate(items.length, (index) {
            final isSelected = _selectedNavIndex == index;
            final item = items[index];
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedNavIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.pillBackground
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item.icon,
                        size: 20,
                        color: isSelected
                            ? AppColors.darkGreen
                            : AppColors.textSecondary,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.label,
                        style: TextStyle(
                          color: isSelected
                              ? AppColors.darkGreen
                              : AppColors.textSecondary,
                          fontSize: 10,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class EcoHomeDashboard extends StatefulWidget {
  const EcoHomeDashboard({super.key});

  @override
  State<EcoHomeDashboard> createState() => _EcoHomeDashboardState();
}

class _EcoHomeDashboardState extends State<EcoHomeDashboard> {
  bool _lampOn = true;
  bool _fanOn = false;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<SensorData>(
      stream: SensorService.watchSensors(),
      initialData: SensorData.fallback,
      builder: (context, snapshot) {
        final sensor = snapshot.data ?? SensorData.fallback;
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(sensor),
              const SizedBox(height: 14),
              _buildHeroStatusCard(sensor),
              const SizedBox(height: 12),
              _buildSensorGrid(sensor),
              const SizedBox(height: 12),
              _buildTrendCard(),
              const SizedBox(height: 12),
              _buildDevicesCard(),
              const SizedBox(height: 14),
              _buildSecuritySectionHeader(),
              const SizedBox(height: 8),
              _buildSecurityActivityCard(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(SensorData sensor) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 36,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.pillBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selamat pagi, apip',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.onlineDot,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    'Kamar Utama',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: AppColors.textPrimary,
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.pillBackground,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.onlineDot,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              const Text(
                'Online',
                style: TextStyle(
                  color: AppColors.darkGreen,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(
            color: AppColors.darkGreen,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Text(
            'NP',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroStatusCard(SensorData sensor) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: sensor.isGasDanger ? AppColors.failSafeTitle : AppColors.darkGreen,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -32,
            top: -42,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 20,
            bottom: 24,
            child: Icon(
              Icons.eco_rounded,
              size: 56,
              color: Colors.white.withValues(alpha: 0.12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Kondisi Ruangan',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: Colors.white,
                        size: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  sensor.overallTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  sensor.overallSubtitle,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.75),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 12),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: Colors.white.withValues(alpha: 0.12),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF8FD3A8),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      sensor.isLive && sensor.updatedAt.isNotEmpty
                          ? 'Live · ${sensor.updatedAt}'
                          : 'Menunggu data sensor…',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 10,
                      ),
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

  Widget _buildSensorGrid(SensorData sensor) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _SensorCard(
                icon: Icons.air_rounded,
                label: 'Gas',
                value: '${sensor.gasAdc}',
                unit: 'ADC',
                status: sensor.gasStatus,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SensorCard(
                icon: Icons.wb_sunny_outlined,
                label: 'Cahaya',
                value: '${sensor.lightAdc}',
                unit: 'ADC',
                status: sensor.lightStatus,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _SensorCard(
                icon: Icons.thermostat_outlined,
                label: 'Suhu',
                value: sensor.temperature.toStringAsFixed(1),
                unit: '°C',
                status: sensor.tempStatus,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _SensorCard(
                icon: Icons.water_drop_outlined,
                label: 'Kelembapan',
                value: '${sensor.humidity}',
                unit: '%',
                status: sensor.humidityStatus,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTrendCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: _cardDecoration(shadowAlpha: 0.06, blurRadius: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tren Sensor',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.pillBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '1H',
                  style: TextStyle(
                    color: AppColors.darkGreen,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Expanded(
                child: _TrendSparkline(
                  title: 'Gas',
                  unit: 'ADC',
                  points: [0.45, 0.52, 0.48, 0.65, 0.58, 0.72, 0.60, 0.55],
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: _TrendSparkline(
                  title: 'Cahaya',
                  unit: 'ADC',
                  points: [0.30, 0.38, 0.42, 0.40, 0.56, 0.62, 0.58, 0.64],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDevicesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: _cardDecoration(shadowAlpha: 0.06, blurRadius: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Perangkat',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.pillBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        color: AppColors.darkGreen,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Otomatis',
                      style: TextStyle(
                        color: AppColors.darkGreen,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _DeviceSwitchRow(
            icon: Icons.lightbulb_outline_rounded,
            name: 'Lampu',
            statusLabel: _lampOn ? 'Menyala' : 'Mati',
            isActive: _lampOn,
            onChanged: (value) => setState(() => _lampOn = value),
          ),
          const SizedBox(height: 8),
          _DeviceSwitchRow(
            icon: Icons.air_rounded,
            name: 'Kipas',
            statusLabel: _fanOn ? 'Menyala' : 'Mati',
            isActive: _fanOn,
            onChanged: (value) => setState(() => _fanOn = value),
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              _DeviceIconBadge(icon: Icons.tune_rounded),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Servo Ventilasi',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                'Tertutup',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 6),
              Icon(
                Icons.chevron_right_rounded,
                size: 16,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSecuritySectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Keamanan & Aktivitas',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        GestureDetector(
          onTap: () => _showEventHistorySheet(context),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Lihat Semua',
                style: TextStyle(
                  color: AppColors.darkGreen,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 2),
              Icon(
                Icons.chevron_right_rounded,
                size: 14,
                color: AppColors.darkGreen,
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showEventHistorySheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.textPrimary.withValues(alpha: 0.38),
      builder: (_) => const _EventHistorySheet(),
    );
  }

  Widget _buildSecurityActivityCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: _cardDecoration(shadowAlpha: 0.06, blurRadius: 22),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.shield_outlined,
                size: 15,
                color: AppColors.darkGreen,
              ),
              SizedBox(width: 7),
              Expanded(
                child: Text(
                  'Fail-Safe siaga · gas terpantau',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          _ActivityItemRow(
            title: 'Gas terdeteksi 1.120 ADC',
            time: '07:42',
          ),
          SizedBox(height: 5),
          _ActivityItemRow(
            title: 'Lampu menyala otomatis',
            time: '07:43',
          ),
        ],
      ),
    );
  }

  static BoxDecoration _cardDecoration({
    double shadowAlpha = 0.05,
    double blurRadius = 18,
  }) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.border),
      boxShadow: [
        BoxShadow(
          color: AppColors.darkGreen.withValues(alpha: shadowAlpha),
          blurRadius: blurRadius,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
}

class _SensorCard extends StatelessWidget {
  const _SensorCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
    required this.status,
  });

  final IconData icon;
  final String label;
  final String value;
  final String unit;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _EcoHomeDashboardState._cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: AppColors.textSecondary),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 3),
              Text(
                unit,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.accentGreen,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  status,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 14,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrendSparkline extends StatelessWidget {
  const _TrendSparkline({
    required this.title,
    required this.unit,
    required this.points,
  });

  final String title;
  final String unit;
  final List<double> points;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              unit,
              style: const TextStyle(
                color: AppColors.mutedGreen,
                fontSize: 9,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SparklineChart(points: points, height: 30),
      ],
    );
  }
}

class _DeviceIconBadge extends StatelessWidget {
  const _DeviceIconBadge({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: const BoxDecoration(
        color: AppColors.pillBackground,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 15, color: AppColors.darkGreen),
    );
  }
}

class _DeviceSwitchRow extends StatelessWidget {
  const _DeviceSwitchRow({
    required this.icon,
    required this.name,
    required this.statusLabel,
    required this.isActive,
    required this.onChanged,
  });

  final IconData icon;
  final String name;
  final String statusLabel;
  final bool isActive;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _DeviceIconBadge(icon: icon),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          statusLabel,
          style: TextStyle(
            color: isActive ? AppColors.accentGreen : AppColors.textSecondary,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () => onChanged(!isActive),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 36,
            height: 22,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isActive ? AppColors.darkGreen : const Color(0xFFE7EDE3),
              borderRadius: BorderRadius.circular(11),
            ),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 180),
              alignment:
                  isActive ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.darkGreen.withValues(alpha: 0.2),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActivityItemRow extends StatelessWidget {
  const _ActivityItemRow({
    required this.title,
    required this.time,
  });

  final String title;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: AppColors.trendGreen,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10.5,
            ),
          ),
        ),
        Text(
          time,
          style: const TextStyle(
            color: AppColors.mutedGreen,
            fontSize: 9.5,
          ),
        ),
      ],
    );
  }
}

class _EventHistorySheet extends StatelessWidget {
  const _EventHistorySheet();

  static const List<_HistoryEvent> _events = [
    _HistoryEvent(
      title: 'Gas terdeteksi',
      subtitle: '1.120 ADC · melebihi ambang 1000 ADC',
      time: '07:42',
      dotColor: Color(0xFFDB5A4E),
      badgeBg: AppColors.failSafeBg,
      iconColor: Color(0xFFDB5A4E),
      icon: Icons.air_rounded,
    ),
    _HistoryEvent(
      title: 'Fail-Safe aktif',
      subtitle: 'Kipas menyala, ventilasi dibuka otomatis',
      time: '07:42',
      dotColor: AppColors.warningAmber,
      badgeBg: AppColors.warningPillBg,
      iconColor: AppColors.warningAmber,
      icon: Icons.warning_amber_rounded,
    ),
    _HistoryEvent(
      title: 'Lampu menyala otomatis',
      subtitle: 'Menyesuaikan pembacaan LDR 420 ADC',
      time: '07:43',
      dotColor: AppColors.trendGreen,
      badgeBg: AppColors.pillBackground,
      iconColor: AppColors.darkGreen,
      icon: Icons.lightbulb_outline_rounded,
    ),
    _HistoryEvent(
      title: 'Perintah suara',
      subtitle: '“Matikan lampu kamar.” · Echo Assistant',
      time: '07:50',
      dotColor: AppColors.darkGreen,
      badgeBg: AppColors.pillBackground,
      iconColor: AppColors.darkGreen,
      icon: Icons.mic_none_rounded,
    ),
    _HistoryEvent(
      title: 'Koneksi terputus',
      subtitle: 'Perangkat offline selama 48 detik',
      time: '08:12',
      dotColor: Color(0xFF8B9C86),
      badgeBg: Color(0xFFF3F6EF),
      iconColor: AppColors.textSecondary,
      icon: Icons.wifi_off_rounded,
    ),
    _HistoryEvent(
      title: 'Koneksi pulih',
      subtitle: 'ESP32-S3 kembali terhubung · Wi-Fi kuat',
      time: '08:13',
      dotColor: AppColors.accentGreen,
      badgeBg: AppColors.statusPillBackground,
      iconColor: AppColors.accentGreen,
      icon: Icons.wifi_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.68,
      ),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x261B2B24),
            blurRadius: 40,
            offset: Offset(0, -12),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFDDE5D8),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Riwayat Kejadian',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.3,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Kamar Utama · hari ini',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF3F6EF),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _events.length,
              itemBuilder: (context, index) => _TimelineEventRow(
                event: _events[index],
                isLast: index == _events.length - 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryEvent {
  const _HistoryEvent({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.dotColor,
    required this.badgeBg,
    required this.iconColor,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String time;
  final Color dotColor;
  final Color badgeBg;
  final Color iconColor;
  final IconData icon;
}

class _TimelineEventRow extends StatelessWidget {
  const _TimelineEventRow({
    required this.event,
    required this.isLast,
  });

  final _HistoryEvent event;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 14,
            child: Column(
              children: [
                const SizedBox(height: 8),
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: event.dotColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: const Color(0xFFE7EDE3),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: event.badgeBg,
              shape: BoxShape.circle,
            ),
            child: Icon(event.icon, size: 14, color: event.iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 4 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    event.subtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 9.5,
                      height: 1.37,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            event.time,
            style: const TextStyle(
              color: AppColors.mutedGreen,
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

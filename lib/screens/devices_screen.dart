import 'package:flutter/material.dart';
import 'package:ecohome/theme/app_colors.dart';
import 'package:ecohome/widgets/sparkline_chart.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  int _selectedSegment = 0; // 0 = Monitoring, 1 = Kontrol
  String _selectedRange = '1H';
  bool _failSafeActive = false;
  bool _autoMode = true;
  bool _lampOn = true;
  double _lampBrightness = 72;
  bool _fanOn = false;
  double _servoPosition = 0;

  static const _ranges = ['1H', '6H', '12H', '24H'];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 14),
          _buildSegmentedControl(),
          const SizedBox(height: 12),
          if (_selectedSegment == 0) ...[
            _buildTimeRangeSelector(),
            const SizedBox(height: 12),
            _buildMq135Card(),
            const SizedBox(height: 12),
            _buildLdrCard(),
            const SizedBox(height: 12),
            _buildDht11Card(),
          ] else ...[
            _buildControlPanel(),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader() {
    final subtitle = _selectedSegment == 0
        ? 'Kamar Utama · 3 perangkat aktif'
        : (_failSafeActive
            ? 'Kamar Utama · Fail-Safe aktif'
            : 'Kamar Utama · Kontrol perangkat');

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Perangkat',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => setState(() => _failSafeActive = !_failSafeActive),
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: _failSafeActive ? AppColors.failSafeBg : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: _failSafeActive
                    ? AppColors.failSafeBorder
                    : AppColors.border,
              ),
            ),
            child: Icon(
              _failSafeActive
                  ? Icons.notifications_active_rounded
                  : Icons.notifications_none_rounded,
              color: _failSafeActive
                  ? AppColors.failSafeTitle
                  : AppColors.textPrimary,
              size: 18,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSegmentedControl() {
    return Container(
      height: 40,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.segmentBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          _SegmentTab(
            label: 'Monitoring',
            isSelected: _selectedSegment == 0,
            onTap: () => setState(() => _selectedSegment = 0),
          ),
          const SizedBox(width: 4),
          _SegmentTab(
            label: 'Kontrol',
            isSelected: _selectedSegment == 1,
            onTap: () => setState(() => _selectedSegment = 1),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeRangeSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _ranges.map((range) {
          final isSelected = _selectedRange == range;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedRange = range),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                height: 30,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.darkGreen : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: isSelected
                      ? null
                      : Border.all(color: AppColors.border),
                ),
                child: Text(
                  range,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMq135Card() {
    return const _SensorChartCard(
      icon: Icons.air_rounded,
      title: 'MQ-135',
      subtitle: 'Sensor kualitas udara',
      statusLabel: 'Aman',
      statusColor: AppColors.accentGreen,
      value: '680',
      unit: 'ADC',
      delta: '▲ 12 ADC',
      points: [0.42, 0.48, 0.44, 0.55, 0.52, 0.64, 0.58, 0.61],
      thresholdRatio: 0.82,
      thresholdLabel: 'Batas 1000 ADC',
    );
  }

  Widget _buildLdrCard() {
    return const _SensorChartCard(
      icon: Icons.wb_sunny_outlined,
      title: 'LDR',
      subtitle: 'Sensor cahaya',
      statusLabel: 'Terang',
      statusColor: AppColors.accentGreen,
      value: '420',
      unit: 'ADC',
      delta: '▲ 8 ADC',
      points: [0.35, 0.39, 0.42, 0.38, 0.46, 0.52, 0.48, 0.54],
      thresholdRatio: 0.72,
      thresholdLabel: 'Gelap ≥ 500 ADC',
    );
  }

  Widget _buildDht11Card() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _IconBadge(icon: Icons.thermostat_outlined),
              const SizedBox(width: 8),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DHT11',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Suhu & kelembapan',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 9.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.statusPillBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Stabil',
                  style: TextStyle(
                    color: AppColors.darkGreen,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: _DhtMetricColumn(
                  label: 'Suhu',
                  value: '28.4',
                  unit: '°C',
                  points: [0.45, 0.48, 0.50, 0.47, 0.52, 0.51, 0.54, 0.53],
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: _DhtMetricColumn(
                  label: 'Kelembapan',
                  value: '62',
                  unit: '%',
                  points: [0.58, 0.55, 0.60, 0.62, 0.59, 0.64, 0.61, 0.62],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildControlPanel() {
    final brightnessInt = _lampBrightness.round();
    final effectiveFanOn = _failSafeActive ? true : _fanOn;
    final effectiveServoPos = _failSafeActive ? 90.0 : _servoPosition;
    final servoInt = effectiveServoPos.round();
    final servoLabel = servoInt == 0 ? 'Tertutup' : 'Terbuka';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_failSafeActive) ...[
          _buildFailSafeBanner(),
          const SizedBox(height: 12),
        ],

        // Mode selector: Otomatis | Manual
        Container(
          height: 36,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.segmentBackground,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              _SegmentTab(
                label: 'Otomatis',
                isSelected: _autoMode,
                radius: 14,
                onTap: () => setState(() => _autoMode = true),
              ),
              const SizedBox(width: 4),
              _SegmentTab(
                label: 'Manual',
                isSelected: !_autoMode,
                radius: 14,
                onTap: () => setState(() => _autoMode = false),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Lampu card with brightness slider
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          decoration: _cardDecoration(),
          child: Column(
            children: [
              Row(
                children: [
                  const _IconBadge(
                    icon: Icons.lightbulb_outline_rounded,
                    size: 32,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Lampu',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _lampOn
                              ? 'Menyala · $brightnessInt% kecerahan'
                              : 'Mati · ${_autoMode ? 'mode otomatis' : 'mode manual'}',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 9.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _GreenToggle(
                    value: _lampOn,
                    onChanged: (v) => setState(() => _lampOn = v),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Kecerahan',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '$brightnessInt%',
                    style: const TextStyle(
                      color: AppColors.darkGreen,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              _EcoSlider(
                value: _lampBrightness,
                onChanged: (v) => setState(() {
                  _lampBrightness = v;
                  if (v > 0 && !_lampOn) _lampOn = true;
                }),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Kipas card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          decoration: _cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const _IconBadge(icon: Icons.air_rounded, size: 32),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Kipas',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _failSafeActive
                              ? 'Menyala paksa'
                              : '${effectiveFanOn ? 'Menyala' : 'Mati'} · ${_autoMode ? 'mode otomatis' : 'mode manual'}',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 9.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_failSafeActive) ...[
                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 14,
                      color: AppColors.warningAmber,
                    ),
                    const SizedBox(width: 6),
                  ],
                  _GreenToggle(
                    value: effectiveFanOn,
                    onChanged: _failSafeActive
                        ? null
                        : (v) => setState(() => _fanOn = v),
                  ),
                ],
              ),
              if (_failSafeActive) ...[
                const SizedBox(height: 10),
                const _LockedSafetyNote(),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Servo Ventilasi card with position slider
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          decoration: _cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const _IconBadge(icon: Icons.tune_rounded, size: 32),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Servo Ventilasi',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Ventilasi otomatis',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 9.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _failSafeActive
                          ? AppColors.warningPillBg
                          : (servoInt == 0
                              ? const Color(0xFFF1F4EF)
                              : AppColors.statusPillBackground),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      servoLabel,
                      style: TextStyle(
                        color: _failSafeActive
                            ? AppColors.warningAmber
                            : (servoInt == 0
                                ? AppColors.textSecondary
                                : AppColors.accentGreen),
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (_failSafeActive) ...[
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 14,
                      color: AppColors.warningAmber,
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Posisi',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '$servoLabel · $servoInt%',
                    style: const TextStyle(
                      color: AppColors.darkGreen,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              _EcoSlider(
                value: effectiveServoPos,
                activeTrackColor: _failSafeActive
                    ? AppColors.warningTrackGreen
                    : AppColors.onlineDot,
                thumbBorderColor: _failSafeActive
                    ? AppColors.warningThumbBorder
                    : AppColors.onlineDot,
                onChanged: _failSafeActive
                    ? null
                    : (v) => setState(() => _servoPosition = v),
              ),
              if (_failSafeActive) ...[
                const SizedBox(height: 8),
                const _LockedSafetyNote(),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Reset Mode Otomatis button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton(
            onPressed: () {
              setState(() {
                _failSafeActive = false;
                _autoMode = true;
                _lampOn = true;
                _lampBrightness = 72;
                _fanOn = false;
                _servoPosition = 0;
              });
            },
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(26),
              ),
            ),
            child: const Text(
              'Reset Mode Otomatis',
              style: TextStyle(
                color: AppColors.darkGreen,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Info note
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 1),
              child: Icon(
                Icons.info_outline_rounded,
                size: 13,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              child: Text(
                'Kembalikan semua perangkat ke kendali otomatis berdasarkan pembacaan sensor.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 9.5,
                  height: 1.47,
                ),
              ),
            ),
          ],
        ),
        if (!_failSafeActive) ...[
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const _IconBadge(icon: Icons.wifi_rounded, size: 26),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '3 perangkat terhubung',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 1),
                      Text(
                        'ESP32-S3 · Wi-Fi kuat',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.onlineDot,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildFailSafeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.failSafeBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.failSafeBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: const BoxDecoration(
              color: AppColors.failSafeIconBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              size: 15,
              color: AppColors.failSafeTitle,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fail-Safe Aktif',
                  style: TextStyle(
                    color: AppColors.failSafeTitle,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'MQ-135 1.120 ADC melebihi 1000 ADC',
                  style: TextStyle(
                    color: AppColors.failSafeSubtitle,
                    fontSize: 9.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.border),
      boxShadow: [
        BoxShadow(
          color: AppColors.darkGreen.withValues(alpha: 0.06),
          blurRadius: 22,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}

class _SegmentTab extends StatelessWidget {
  const _SegmentTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.radius = 16,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(radius),
            boxShadow: isSelected
                ? const [
                    BoxShadow(
                      color: Color(0x191F4E3A),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? AppColors.darkGreen : AppColors.textSecondary,
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon, this.size = 28});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.pillBackground,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: size * 0.52,
        color: AppColors.darkGreen,
      ),
    );
  }
}

class _GreenToggle extends StatelessWidget {
  const _GreenToggle({
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onChanged == null ? null : () => onChanged!(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 38,
        height: 22,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: value ? AppColors.darkGreen : const Color(0xFFE7EDE3),
          borderRadius: BorderRadius.circular(11),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 180),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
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
    );
  }
}

class _LockedSafetyNote extends StatelessWidget {
  const _LockedSafetyNote();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Icon(
          Icons.lock_outline_rounded,
          size: 12,
          color: AppColors.warningAmber,
        ),
        SizedBox(width: 5),
        Text(
          'Terkunci demi keselamatan',
          style: TextStyle(
            color: AppColors.warningAmber,
            fontSize: 9.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _EcoSlider extends StatelessWidget {
  const _EcoSlider({
    required this.value,
    required this.onChanged,
    this.activeTrackColor = AppColors.onlineDot,
    this.thumbBorderColor = AppColors.onlineDot,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  final Color activeTrackColor;
  final Color thumbBorderColor;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: 6,
        activeTrackColor: activeTrackColor,
        disabledActiveTrackColor: activeTrackColor,
        inactiveTrackColor: AppColors.segmentBackground,
        disabledInactiveTrackColor: AppColors.segmentBackground,
        thumbColor: Colors.white,
        thumbShape: _RingThumbShape(borderColor: thumbBorderColor),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
        trackShape: const RoundedRectSliderTrackShape(),
      ),
      child: Slider(
        value: value,
        min: 0,
        max: 100,
        onChanged: onChanged,
      ),
    );
  }
}

class _RingThumbShape extends SliderComponentShape {
  const _RingThumbShape({required this.borderColor});

  final Color borderColor;

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(16, 16);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final canvas = context.canvas;
    canvas.drawCircle(
      center.translate(0, 1.5),
      8,
      Paint()
        ..color = AppColors.darkGreen.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    canvas.drawCircle(center, 8, Paint()..color = Colors.white);
    canvas.drawCircle(
      center,
      7,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }
}

class _SensorChartCard extends StatelessWidget {
  const _SensorChartCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.statusLabel,
    required this.statusColor,
    required this.value,
    required this.unit,
    required this.delta,
    required this.points,
    required this.thresholdRatio,
    required this.thresholdLabel,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String statusLabel;
  final Color statusColor;
  final String value;
  final String unit;
  final String delta;
  final List<double> points;
  final double thresholdRatio;
  final String thresholdLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
      decoration: _DevicesScreenState._cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _IconBadge(icon: icon),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 9.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.statusPillBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 27,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                unit,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                delta,
                style: const TextStyle(
                  color: AppColors.trendGreen,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SparklineChart(
            points: points,
            height: 62,
            thresholdRatio: thresholdRatio,
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Diperbarui 1 menit lalu',
                style: TextStyle(
                  color: AppColors.mutedGreen,
                  fontSize: 9,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 1.5,
                    color: AppColors.thresholdLine,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    thresholdLabel,
                    style: const TextStyle(
                      color: AppColors.thresholdRed,
                      fontSize: 9,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DhtMetricColumn extends StatelessWidget {
  const _DhtMetricColumn({
    required this.label,
    required this.value,
    required this.unit,
    required this.points,
  });

  final String label;
  final String value;
  final String unit;
  final List<double> points;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 9.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(width: 3),
            Text(
              unit,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SparklineChart(points: points, height: 40),
      ],
    );
  }
}

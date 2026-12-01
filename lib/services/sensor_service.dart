import 'package:firebase_database/firebase_database.dart';

/// Real-time environmental sensor readings from `/sensors` in Firebase RTDB.
class SensorData {
  const SensorData({
    required this.temperature,
    required this.humidity,
    required this.gasAdc,
    required this.lightAdc,
    required this.updatedAt,
    this.isLive = false,
  });

  final double temperature;
  final int humidity;
  final int gasAdc;
  final int lightAdc;
  final String updatedAt;
  final bool isLive;

  static const SensorData fallback = SensorData(
    temperature: 28.4,
    humidity: 62,
    gasAdc: 680,
    lightAdc: 420,
    updatedAt: '',
    isLive: false,
  );

  factory SensorData.fromMap(Map<Object?, Object?> raw) {
    final normalized = <String, Object?>{
      for (final entry in raw.entries)
        entry.key.toString().trim(): entry.value,
    };

    double toDouble(Object? v, double def) =>
        v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? def;
    int toInt(Object? v, int def) =>
        v is num ? v.round() : int.tryParse(v?.toString() ?? '') ?? def;

    return SensorData(
      temperature: toDouble(normalized['temperature'], 28.4),
      humidity: toInt(normalized['humidity'] ?? normalized['humdity'], 62),
      gasAdc: toInt(normalized['gasAdc'], 680),
      lightAdc: toInt(normalized['lightAdc'], 420),
      updatedAt: (normalized['updatedAt'] ?? '').toString(),
      isLive: true,
    );
  }

  bool get isGasDanger => gasAdc > 1000;
  String get gasStatus => isGasDanger ? 'Bahaya' : 'Aman';
  String get lightStatus => lightAdc >= 500 ? 'Gelap' : 'Terang';
  String get tempStatus =>
      (temperature >= 18 && temperature <= 30) ? 'Stabil' : 'Tinggi';
  String get humidityStatus =>
      (humidity >= 40 && humidity <= 60) ? 'Ideal' : 'Normal';

  String get overallTitle => isGasDanger ? 'Bahaya' : 'Normal';
  String get overallSubtitle => isGasDanger
      ? 'Kadar gas melebihi ambang 1000 ADC!'
      : 'Semua sensor dalam batas aman';
}

/// Streams real-time sensor readings from Firebase Realtime Database.
class SensorService {
  SensorService._();

  static final DatabaseReference _sensorsRef =
      FirebaseDatabase.instance.ref('sensors');

  static Stream<SensorData> watchSensors() {
    return _sensorsRef.onValue.map((event) {
      final value = event.snapshot.value;
      if (value is Map<Object?, Object?>) {
        return SensorData.fromMap(value);
      }
      return SensorData.fallback;
    });
  }
}

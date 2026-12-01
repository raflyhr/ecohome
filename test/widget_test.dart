import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecohome/main.dart';

void main() {
  testWidgets('EcoHome Splash, Home, Monitoring, Kontrol, AI, and Profil render cleanly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EcoHomeApp());

    // Splash screen
    expect(find.text('Echo Home'), findsOneWidget);
    expect(find.text('Smart Living, Better Tomorrow.'), findsOneWidget);
    expect(find.text('Menyiapkan rumahmu…'), findsOneWidget);

    // Wait for splash animation & transition to WelcomeScreen
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Sudah punya akun?'), findsOneWidget);

    // Tap Get Started -> go to LoginScreen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Selamat datang kembali.'), findsOneWidget);
    expect(find.text('Ingat saya'), findsOneWidget);

    // Open RegisterScreen via Daftar, then return to LoginScreen
    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();

    expect(find.text('Buat akun baru.'), findsOneWidget);
    expect(find.text('Buat Akun'), findsOneWidget);

    await tester.tap(find.text('Masuk').last);
    await tester.pumpAndSettle();

    // Open ForgotPasswordScreen via Lupa kata sandi?, then return
    await tester.tap(find.text('Lupa kata sandi?'));
    await tester.pumpAndSettle();

    expect(find.text('Kirim Tautan Reset'), findsOneWidget);
    await tester.tap(find.text('Kirim Tautan Reset'));
    await tester.pumpAndSettle();

    expect(find.text('Tautan terkirim'), findsOneWidget);
    expect(find.text('Kirim Ulang Tautan'), findsOneWidget);
    await tester.tap(find.text('Kembali ke Masuk'));
    await tester.pumpAndSettle();

    // Tap Masuk -> enter EcoHomeShell
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    // Home tab
    expect(find.text('Selamat pagi, Nadia'), findsOneWidget);
    expect(find.text('Kondisi Ruangan'), findsOneWidget);
    expect(find.text('Normal'), findsOneWidget);

    // Open Riwayat Kejadian bottom sheet via Lihat Semua
    await tester.tap(find.text('Lihat Semua'));
    await tester.pumpAndSettle();

    expect(find.text('Riwayat Kejadian'), findsOneWidget);
    expect(find.text('Kamar Utama · hari ini'), findsOneWidget);
    expect(find.text('Koneksi pulih'), findsOneWidget);

    // Close bottom sheet
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    // Switch to Perangkat tab (Monitoring)
    await tester.tap(find.text('Perangkat').last);
    await tester.pumpAndSettle();

    expect(find.text('Kamar Utama · 3 perangkat aktif'), findsOneWidget);
    expect(find.text('MQ-135'), findsOneWidget);
    expect(find.text('LDR'), findsOneWidget);
    expect(find.text('DHT11'), findsOneWidget);

    // Switch to Kontrol sub-tab
    await tester.tap(find.text('Kontrol'));
    await tester.pumpAndSettle();

    expect(find.text('Kamar Utama · Kontrol perangkat'), findsOneWidget);
    expect(find.text('Reset Mode Otomatis'), findsOneWidget);
    expect(find.text('3 perangkat terhubung'), findsOneWidget);

    // Trigger Fail-Safe via notification button
    await tester.tap(find.byIcon(Icons.notifications_none_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Kamar Utama · Fail-Safe aktif'), findsOneWidget);
    expect(find.text('Fail-Safe Aktif'), findsOneWidget);
    expect(find.text('MQ-135 1.120 ADC melebihi 1000 ADC'), findsOneWidget);
    expect(find.text('Menyala paksa'), findsOneWidget);
    expect(find.text('Terbuka · 90%'), findsOneWidget);
    expect(find.text('Terkunci demi keselamatan'), findsNWidgets(2));

    // Switch to AI tab
    await tester.tap(find.text('AI'));
    await tester.pumpAndSettle();

    expect(find.text('Echo Assistant'), findsOneWidget);
    expect(find.text('Online · siap membantu'), findsOneWidget);
    expect(find.text('Apakah udara di kamar saya aman?'), findsOneWidget);
    expect(find.text('Lampu kamar telah dimatikan.'), findsOneWidget);

    // Open Voice Assistant via microphone button
    await tester.tap(find.byIcon(Icons.mic_none_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Asisten suara'), findsOneWidget);
    expect(find.text('MENDENGARKAN'), findsOneWidget);
    expect(find.text('Berhenti mendengarkan'), findsOneWidget);

    // Stop listening -> show PERINTAH DIPAHAMI result view
    await tester.tap(find.text('Berhenti mendengarkan'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('PERINTAH DIPAHAMI'), findsOneWidget);
    expect(find.text('“Matikan lampu kamar.”'), findsOneWidget);
    expect(find.text('Lampu Kamar'), findsOneWidget);
    expect(find.text('Dimatikan · 0%'), findsOneWidget);
    expect(find.text('Berhasil'), findsOneWidget);
    expect(find.text('Selesai'), findsOneWidget);
    expect(find.text('Bicara lagi'), findsOneWidget);

    // Close Voice Assistant and switch to Profil tab
    await tester.tap(find.text('Selesai'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    expect(find.text('Nadia Putri'), findsOneWidget);
    expect(find.text('nadia@echohome.id'), findsOneWidget);
    expect(find.text('ESP32-S3 EchoHome-01'), findsOneWidget);
    expect(find.text('Peringatan gas'), findsOneWidget);
    expect(find.text('Keluar'), findsOneWidget);
  });
}

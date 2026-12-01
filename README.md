# Echo Home

**Rancang Bangun Aplikasi Mobile Dashboard Real-Time untuk Monitoring dan Kontrol Otomasi Lingkungan Cerdas Berbasis ESP32-S3**

Echo Home adalah aplikasi mobile berbasis **Flutter** yang terintegrasi dengan mikrokontroler **ESP32-S3** dan **Firebase Realtime Database** untuk memantau kualitas udara, suhu, kelembapan, dan intensitas cahaya secara *real-time*, serta mengendalikan perangkat ruangan (Lampu, Kipas, dan Servo Ventilasi) melalui kontrol manual, **AI Chat (Echo Assistant)**, dan **Voice Control**.

---

## Identitas Kelompok

| Informasi | Detail |
|---|---|
| **Institusi** | Universitas Amikom Yogyakarta — Program Studi S-1 Informatika |
| **Mata Kuliah** | Pemrograman Mobile (ST407) |
| **Kelas** | 25S1IF02 |
| **Kelompok** | Kelompok 7 — Echo Home |
| **Ketua** | Rafly Hermansyah (`25.11.6391`) |
| **Anggota 2** | Maria AnasTasya Goreti Renggo (`25.11.6350`) |
| **Anggota 3** | Afif Ilmawan (`25.11.6373`) |

---

## Fitur Utama & Tambahan

### Fungsi Utama
1. **Monitoring Kondisi Ruangan Real-Time:** Menampilkan pembacaan sensor **MQ-135** (Gas/Asap), **LDR** (Cahaya), serta **DHT11** (Suhu & Kelembapan) secara langsung melalui stream Firebase Realtime Database, dilengkapi grafik tren (`1H`, `6H`, `12H`, `24H`).
2. **Kontrol Manual & Override:** Mengatur Lampu (toggle + kecerahan `0–100%`), Kipas, dan Servo Ventilasi (`0–100%`), serta mode **Otomatis / Manual**.
3. **Voice Control:** Kendali perangkat secara *hands-free* menggunakan mikrofon dan konfirmasi eksekusi visual (*PERINTAH DIPAHAMI*).
4. **AI Chat (Echo Assistant):** Asisten percakapan untuk menanyakan kondisi ruangan terkini, meminta saran efisiensi energi, dan mengirim perintah teks.

### Fitur Tambahan
- **Fail-Safe:** Menyalakan kipas secara paksa dan membuka servo ventilasi (`90%`) ketika kadar gas **MQ-135 > 1000 ADC**, serta mengunci kontrol demi keselamatan.
- **Notifikasi Peringatan Dini:** Peringatan saat gas/suhu melewati ambang batas normal.
- **Autentikasi Akun:** Alur Splash, Onboarding (Welcome), Masuk, Daftar, Lupa Kata Sandi, serta tombol **Logout** di halaman Profil.
- **Riwayat Log Aktivitas:** Catatan perubahan status perangkat dari otomasi sensor maupun kontrol pengguna.
- **Pengaturan Ambang Batas (Custom Threshold):** Penyesuaian ambang batas pemicu otomasi.

---

## Teknologi & Arsitektur

- **Frontend:** Flutter (Material 3, Dart SDK `^3.13.7`)
- **Cloud Database:** Firebase Realtime Database (`firebase_core`, `firebase_database`)
- **Perangkat Keras (IoT):** ESP32-S3 + Sensor DHT11, MQ-135, LDR + Aktuator Lampu, Kipas, Buzzer, Servo Ventilasi
- **Platform Target:** Web (untuk pengujian cepat) & Android (`com.apip.ecohome`)

---

## Struktur Folder Utama

```text
lib/
├── main.dart                         # Entry point & inisialisasi Firebase
├── firebase_options.dart             # Konfigurasi Firebase Web & Android
├── services/
│   └── sensor_service.dart           # Stream real-time node /sensors dari Firebase RTDB
├── screens/
│   ├── splash_screen.dart            # Layar pembuka
│   ├── welcome_screen.dart           # Onboarding + preview sensor real-time
│   ├── login_screen.dart             # Halaman Masuk
│   ├── register_screen.dart          # Halaman Daftar
│   ├── forgot_password_screen.dart   # Pemulihan kata sandi
│   ├── home_screen.dart              # Shell navigasi & Dashboard real-time
│   ├── devices_screen.dart           # Tab Monitoring & Tab Kontrol (+ Fail-Safe)
│   ├── ai_screen.dart                # Echo Assistant (AI Chat)
│   ├── voice_assistant_screen.dart   # Layar Voice Control
│   └── profile_screen.dart           # Profil, preferensi, status perangkat & Logout
├── theme/
│   └── app_colors.dart               # Palet warna aplikasi
└── widgets/
    └── sparkline_chart.dart          # Grafik sparkline sensor
```

---

## Struktur Firebase Realtime Database

Saat ini node **`/sensors`** sudah aktif tersinkronisasi secara *real-time* dengan `WelcomeScreen` dan `EcoHomeDashboard`:

```json
{
  "sensors": {
    "temperature": 28.4,
    "humidity": 62,
    "gasAdc": 680,
    "lightAdc": 420,
    "updatedAt": "2026-11-30T22:00:00Z"
  }
}
```

Rancangan lengkap pengembangan lanjutan (`/control`, `/history`, penyimpanan JSON lokal, dan integrasi ESP32-S3) terdokumentasi di [.rancangan.md](.rancangan.md).

---

## Cara Menjalankan Project

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Jalankan di Chrome (Web):**
   ```bash
   flutter run -d chrome
   ```
3. **Jalankan / Build di Android:**
   ```bash
   flutter run
   # atau build APK
   flutter build apk
   ```
   *(Pastikan file `android/app/google-services.json` sudah tersedia dan **Developer Mode** di Windows aktif jika diminta dukungan symlink plugin).*

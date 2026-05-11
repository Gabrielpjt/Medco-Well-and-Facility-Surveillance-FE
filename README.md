# Well and Facility Surveillance (WFS)

Aplikasi mobile untuk monitoring dan surveillance sumur minyak dan fasilitas produksi dengan fitur offline-first dan sinkronisasi data otomatis.

## 📱 Fitur Utama

### 🔐 Autentikasi
- Login dengan email dan password
- Validasi kredensial
- Session management

### 🏠 Dashboard
- Overview data real-time
- Status GPS dengan akurasi tinggi
- Quick overview (Wells Done, Facilities, Pending, Last Sync)
- Recent activity tracking

### 🛢️ Well Surveillance
- Daftar sumur dengan jarak real-time dari lokasi user
- Sorting otomatis berdasarkan jarak terdekat
- Status sumur (Active/Inactive)
- **📸 OCR Camera Integration**: Capture gauge readings automatically
- Form recording WHP (Well Head Pressure):
  - Tubing Pressure (PSI) - with camera OCR
  - Casing Pressure (PSI) - with camera OCR
  - Choke Size (1/64")
  - Flow Rate (BOPD)
  - Water Cut (%)
- Lock/unlock form berdasarkan jarak (≤100m)

### 🏭 Facility Surveillance
- Daftar fasilitas dengan jarak real-time
- Tipe fasilitas (Separator, Compressor, dll)
- Form Storage Data:
  - Tank Level (%)
  - Capacity (bbl)
  - Vapor Pressure (psi)
- Form Equipment Health (coming soon)

### 📍 Geolocation Tracking
- Continuous GPS tracking
- Offline location logging
- Auto-sync saat online kembali
- Perhitungan jarak real-time ke wells/facilities

### 🔄 Data Synchronization
- Offline-first architecture
- Queue management untuk data offline
- Auto-sync saat koneksi tersedia
- Sync history dengan status tracking
- Manual sync trigger

## 🛠️ Teknologi

- **Framework**: Flutter 3.11.5+
- **Language**: Dart
- **State Management**: StatefulWidget
- **Local Storage**: SharedPreferences
- **Geolocation**: Geolocator
- **Connectivity**: Connectivity Plus
- **OCR**: Google ML Kit Text Recognition
- **Camera**: Image Picker

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  geolocator: ^10.1.0
  connectivity_plus: ^5.0.2
  shared_preferences: ^2.2.2
  image_picker: ^1.0.7
  google_mlkit_text_recognition: ^0.11.0
  permission_handler: ^11.3.0
```

## 🚀 Instalasi

### Prerequisites
- Flutter SDK 3.11.5 atau lebih tinggi
- Android Studio / VS Code
- Android SDK (untuk Android)
- Xcode (untuk iOS)

### Setup Project

1. Clone repository
```bash
git clone https://github.com/yourusername/well_and_facility_surveilence.git
cd well_and_facility_surveilence
```

2. Install dependencies
```bash
flutter pub get
```

3. Run aplikasi
```bash
flutter run
```

### Build APK (Android)
```bash
flutter build apk --release
```

### Build iOS
```bash
flutter build ios --release
```

## 📱 Testing di Device

### Android
1. Enable Developer Mode di phone
2. Enable USB Debugging
3. Connect via USB
4. Run `flutter devices` untuk cek koneksi
5. Run `flutter run`

### Permissions
Aplikasi memerlukan permissions berikut:
- **Location** (Fine & Coarse): Untuk tracking GPS
- **Internet**: Untuk sinkronisasi data
- **Network State**: Untuk monitoring koneksi

## 🔑 Login Credentials (Demo)

```
Email: gabriel@medco.com
Password: gabrielhalomoan
```

## 📁 Struktur Project

```
lib/
├── app/                    # Application layer
│   ├── app.dart           # Main app widget
│   ├── router/            # Navigation & routing
│   ├── theme/             # App theme configuration
│   ├── config/            # App configuration
│   └── providers/         # State management providers
│
├── core/                   # Core utilities & infrastructure
│   ├── database/          # Local database
│   ├── network/           # API client & network utilities
│   ├── sync/              # Data synchronization logic
│   ├── storage/           # Local storage utilities
│   ├── connectivity/      # Connectivity monitoring
│   ├── errors/            # Error handling
│   ├── utils/             # Utility functions
│   ├── constants/         # App constants
│   ├── extensions/        # Dart extensions
│   └── widgets/           # Core reusable widgets
│
├── features/              # Feature modules (by domain)
│   ├── auth/             # Authentication feature
│   │   ├── data/         # Data layer (repositories, data sources)
│   │   ├── domain/       # Domain layer (entities, use cases)
│   │   └── presentation/ # Presentation layer (screens, widgets)
│   │
│   ├── home/             # Home/Dashboard feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── wells/            # Well surveillance feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── facilities/       # Facility surveillance feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── sync/             # Data sync feature
│       ├── data/
│       ├── domain/
│       └── presentation/
│
└── shared/               # Shared across features
    ├── models/           # Shared data models
    ├── enums/            # Shared enumerations
    └── types/            # Shared type definitions
```

### Penjelasan Struktur

#### 📱 app/
Layer aplikasi yang mengatur konfigurasi global, routing, theme, dan providers.

#### 🔧 core/
Infrastruktur dan utilities yang digunakan di seluruh aplikasi:
- **database/**: SQLite, Hive, atau database lokal lainnya
- **network/**: HTTP client, API endpoints, interceptors
- **sync/**: Logic untuk sinkronisasi data offline/online
- **storage/**: SharedPreferences, Secure Storage
- **connectivity/**: Monitor status koneksi internet
- **errors/**: Custom exceptions dan error handling
- **utils/**: Helper functions, formatters, validators
- **constants/**: App constants, API keys (encrypted)
- **extensions/**: Dart extensions untuk String, DateTime, dll
- **widgets/**: Reusable widgets yang digunakan di banyak feature

#### 🎯 features/
Setiap feature diorganisir dengan Clean Architecture:
- **data/**: Repositories, data sources (remote/local), DTOs
- **domain/**: Entities, use cases, repository interfaces
- **presentation/**: Screens, widgets, state management

#### 🔄 shared/
Resource yang di-share antar features:
- **models/**: Data models yang digunakan di multiple features
- **enums/**: Enumerations yang di-share
- **types/**: Type definitions dan typedefs
```

## 🎨 Design System

### Colors
- **Primary Blue**: #1E88E5
- **Dark Blue**: #0D47A1
- **Success Green**: #4CAF50
- **Error Red**: #F44336
- **Warning Orange**: #FF9800

### Theme
- Dark mode dengan gradient background
- Diagonal gradient (black → dark grey → grey)
- Card-based UI dengan rounded corners
- Consistent spacing dan typography

## 🔧 Konfigurasi

### Android Manifest
Permissions sudah dikonfigurasi di `android/app/src/main/AndroidManifest.xml`:
- ACCESS_FINE_LOCATION
- ACCESS_COARSE_LOCATION
- ACCESS_BACKGROUND_LOCATION
- INTERNET
- ACCESS_NETWORK_STATE
- CAMERA (for OCR feature)

### iOS Info.plist
Tambahkan permissions di `ios/Runner/Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>This app needs camera access to capture gauge readings for automatic data entry.</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs photo library access to select images for gauge reading analysis.</string>
```

## 📸 OCR Camera Feature

### Overview
Aplikasi dilengkapi dengan fitur OCR (Optical Character Recognition) untuk membaca nilai gauge secara otomatis menggunakan kamera.

### Cara Penggunaan
1. Buka form WHP Recording atau Storage Data
2. Tap icon kamera (📷) pada field Tubing Pressure atau Casing Pressure
3. Arahkan kamera ke gauge dan capture foto
4. Tunggu 1-3 detik untuk processing
5. Nilai akan otomatis terisi di field

### Tips untuk Hasil Terbaik
- ✅ Gunakan pencahayaan yang baik
- ✅ Capture gauge dari depan (tidak miring)
- ✅ Pastikan angka terlihat jelas
- ✅ Tahan kamera dengan stabil
- ❌ Hindari foto blur atau gelap

### Dokumentasi Lengkap
Lihat [OCR_CAMERA_FEATURE.md](OCR_CAMERA_FEATURE.md) untuk dokumentasi teknis lengkap dan [CAMERA_OCR_USAGE.md](CAMERA_OCR_USAGE.md) untuk panduan pengguna.
<key>NSLocationWhenInUseUsageDescription</key>
<string>App needs location for well/facility distance tracking</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>App needs location for continuous tracking</string>
```

## 🐛 Known Issues

1. GPS mungkin tidak bekerja di emulator Windows
2. Background location tracking memerlukan permission khusus di iOS
3. Mock data digunakan untuk development (perlu integrasi API)

## 🚧 TODO / Roadmap

- [ ] Integrasi dengan REST API backend
- [ ] Implementasi camera untuk form fields
- [ ] Push notifications untuk sync reminders
- [ ] Export data ke PDF/Excel
- [ ] Multi-language support
- [ ] Dark/Light theme toggle
- [ ] Biometric authentication
- [ ] Offline maps integration

## 👥 Contributors

- Developer: [Your Name]
- Company: Medco Energi

## 📄 License

Copyright © 2024 Medco Energi. All rights reserved.

## 📞 Support

Untuk bantuan atau pertanyaan, hubungi:
- Email: support@medco.com
- Phone: +62-xxx-xxxx-xxxx

## 🔄 Version History

### v1.0.0 (Current)
- Initial release
- Login & authentication
- Well surveillance dengan GPS tracking
- Facility surveillance
- Offline data sync
- Form recording (WHP, Storage Data)

---

**Built with ❤️ using Flutter**

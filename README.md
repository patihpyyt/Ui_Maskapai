# Dermaga - Aplikasi Tiket Kapal (Flutter) - UTS TRPL B

Kode wajib dosen: **ohmygd** (ada di `lib/main.dart` baris 3 dan `DataApp.kodeUTS` di `lib/data.dart`)

## Cara menjalankan
1. `flutter create dermaga`
2. Salin folder `lib/` dan `assets/` dari zip ini, timpa `pubspec.yaml`
3. `flutter pub get` lalu `flutter run`

## Checklist ketentuan PDF -> lokasi di kode
| Ketentuan PDF | Lokasi |
|---|---|
| Utama 1: minimal 4 menu | `MainPage` (main.dart) - Beranda, Jadwal, Tiket, Profil |
| Utama 2: tiap menu beda fungsi | `HomePage`, `JadwalPage`, `TiketPage`, `ProfilPage` |
| Utama 3 / Wajib: Navigation & Routing | `routes` di `DermagaApp` + `Navigator.pushNamed` |
| Utama 4 / Wajib: Form Validation | `Validasi` (komponen.dart), `BookingPage`, `FormCari` |
| Utama 5 / Wajib: Menu Profile (nama, NIM, prodi, foto) | `ProfilPage` (halaman.dart), data di `DataApp` (data.dart) |
| Utama 6 / Wajib: Image | `GambarNet`, `Image.asset` di profil |
| Utama 6 / Wajib: Text, Button, Container | semua halaman, `TombolUtama`, `TombolGaris` |
| Utama 6 / Wajib: Card | `KartuPutih`, `KartuKapal`, `KartuTiket` |
| Utama 6 / Wajib: Styling/Decoration | `BoxDecoration`, `Gaya.inputDekorasi` |
| Utama 6 / Wajib: Google Fonts | `Gaya` (Poppins & Inter) |
| Utama 7: Splash Screen | `SplashScreen` (main.dart) |
| Utama 7: Lottie Animation | `DialogSukses` (pemesanan.dart) + `assets/lottie/sukses.json` |
| Utama 7: Hero Animation | `KartuKapal` -> `DetailPage` (tag `foto-<id>`) |
| Utama 7: Custom AppBar | `AppBarKustom` (komponen.dart) |
| Utama 7: Bottom Navigation | `MainPage` |
| Utama 7: Tab Bar | `JadwalPage` |
| Utama 7: Drawer | `MainPage` (drawer) |
| Utama 7: Dialog | `DialogInfo`, `DialogKonfirmasi`, `DialogSukses` |
| Utama 7: Floating Action Button | `MainPage` (tab Tiket) |
| Utama 8: Scroll Direction | `ListView` horizontal di `HomePage` |
| Utama 9: desain konsisten | `Warna` & `Gaya` (komponen.dart) |
| Utama 11: kode ohmygd | `main.dart` + `DataApp.kodeUTS` |

## Yang wajib diganti sebelum dikumpul
- Nama, NIM, prodi: `lib/data.dart` (`DataApp.namaMhs`, `nimMhs`, `prodiMhs`)
- Foto profil: timpa `assets/images/foto_profil.png` dengan fotomu (nama file sama)

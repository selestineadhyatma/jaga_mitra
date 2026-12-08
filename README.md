# jaga.sport Mitra (Flutter)

Aplikasi **merchant / mitra** jaga.sport, dibuat mengikuti tab "2. APK Merchant (Mitra)"
pada mockup `system-booking/mockup-webview`. Hanya bagian mitra; customer dan superadmin
tidak disertakan. Data masih contoh (mock) yang disalin dari `js/data.js`.

## Cara menjalankan

Folder ini berisi `lib/` dan `pubspec.yaml`. Folder platform (android/ios) dibuat oleh Flutter:

```bash
cd jaga_mitra
flutter create . --platforms=android,ios --project-name jaga_mitra
flutter pub get
flutter run
```

Catatan:
- Font **Plus Jakarta Sans** diunduh lewat paket `google_fonts` saat pertama dijalankan,
  jadi perlu internet. Untuk build release Android, pastikan
  `android/app/src/main/AndroidManifest.xml` memuat
  `<uses-permission android:name="android.permission.INTERNET"/>`.
- Warna, radius, bayangan, dan ikon diambil langsung dari `css/style.css` dan `js/app.js`.

## Tampilan di bingkai iPhone

Saat dijalankan di layar lebar (Chrome/web, desktop, tablet), aplikasi otomatis tampil di dalam
bingkai iPhone (`assets/images/iphone_frame.png`, diatur di `_phoneFrame` pada `lib/main.dart`).
Di HP asli aplikasi tampil layar penuh. Untuk melihatnya: `flutter run -d chrome`.

## Layar (sesuai mockup)

| Mockup | File |
|---|---|
| Tab **Toko** (aktivitas cabang, saldo, 6 menu kelola) | `screens/store_screen.dart` |
| Tab **Jadwal** (jenis olahraga, court, tanggal, blokir Walk-In) | `screens/schedule_screen.dart` |
| Tab **Refund** (setujui / tolak) | `screens/refunds_screen.dart` |
| Tab **Keuangan** (saldo, escrow, rincian, tarik dana) | `screens/finance_screen.dart` |
| Sub: **Lokasi & Jenis Lapangan** | `screens/locations_screen.dart` |
| Sub: **Atur Harga Jam Sibuk** | `screens/pricing_screen.dart` |
| Sub: **Scan QR Check-in Tamu** | `screens/checkin_screen.dart` |
| Dialog: pilih cabang, tambah court, tambah lokasi, tutup darurat | `widgets/dialogs.dart` |

State dan logika (harga slot, hitungan statistik, tarik dana, refund, check-in) ada di
`state/merchant_store.dart`.

## Belum ada di mockup (langkah berikutnya)

- Backend / API nyata (sekarang data hanya di memori, hilang saat aplikasi ditutup).
- Kamera untuk scan QR sungguhan (mockup hanya menampilkan QR placeholder).
- Login mitra.

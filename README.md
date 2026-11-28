<img width="1920" height="1080" alt="Screenshot 2026-11-28 095040" src="https://github.com/user-attachments/assets/99787e0c-e410-4faa-9bac-3e2b4872c903" /># NusaEvent Hub

Aplikasi Flutter untuk menampilkan daftar seminar dan workshop, galeri poster, denah venue, serta pendaftaran dan pembatalan tiket. Dibuat sebagai **Tugas 05 (Sesi 5)** mata kuliah dengan kode **IF31033**.

## Identitas

| | |
|---|---|
| Nama | Bunga Octavia Ramadani |
| NIM | 20240040152 |
| Kelas | TI24D |
| Program Studi | Teknik Informatika |
| Dosen Pengampu | Yulhan Wahyudin, M.Kom |
| Nama Proyek | `tugas_sesi_5` |

## Fitur

**1. Seminar & Workshop**
- Daftar seminar dengan `ListView.builder` dan kartu interaktif `InkWell`.
- Filter kategori **AI, Mobile, IoT, Cybersecurity** lewat chip dan bottom sheet.
- Ketuk kartu untuk membuka formulir pendaftaran.

**2. Galeri & Denah Venue**
- Poster seminar dalam `GridView.builder` (jumlah kolom menyesuaikan lebar layar).
- Denah venue dengan `InteractiveViewer`: dapat digeser dan diperbesar, dengan tombol reset tampilan.

**3. Tiket Terdaftar**
- Menampilkan tiket aktif beserta total pembayaran.
- Pembatalan dengan geser (`Dismissible`) atau ikon hapus, selalu dengan dialog konfirmasi `AlertDialog`.

**Formulir pendaftaran**
- Validasi dengan `GlobalKey<FormState>`.
- Pilihan tipe peserta, tanggal kehadiran (`showDatePicker`), paket seminar kit, donasi, dan persetujuan tata tertib.
- Indikator loading (2 detik) dan `SnackBar` setelah pendaftaran berhasil.

**Umum**
- Material 3, tampilan responsif, dan bebas layout overflow.

## Aturan Validasi Formulir

| Kolom | Aturan |
|---|---|
| Nama Lengkap | Wajib, minimal 3 karakter, hanya huruf, spasi, titik, apostrof, atau tanda hubung |
| NIM | Wajib, hanya angka, 8 sampai 12 digit |
| Email | Wajib dan berformat email yang valid |
| Nomor WhatsApp | Wajib, format `08xx`, `62xx`, atau `+628xx` (10 sampai 14 digit) |
| Tipe Peserta | Wajib dipilih (Mahasiswa, Dosen, Umum) |
| Tanggal Kehadiran | Wajib dipilih, dibatasi pada rentang tanggal acara |
| Tata Tertib | Harus dicentang |

## Struktur Proyek

```
lib/
├── models/
│   ├── event_item.dart
│   └── registration_ticket.dart
├── data/
│   └── sample_events.dart
├── widgets/
│   ├── event_card.dart
│   ├── filter_bottom_sheet.dart
│   └── venue_map_viewer.dart
├── screens/
│   ├── home_events_screen.dart
│   ├── event_registration_screen.dart
│   └── registered_tickets_screen.dart
└── main.dart
```

| File | Fungsi |
|---|---|
| `main.dart` | Titik masuk aplikasi dan tema Material 3 |
| `models/event_item.dart` | Model seminar, serta fungsi `formatRupiah()` dan `formatDate()` |
| `models/registration_ticket.dart` | Model tiket pendaftaran |
| `data/sample_events.dart` | Kategori dan 8 data seminar contoh |
| `widgets/event_card.dart` | Kartu seminar (`InkWell`) |
| `widgets/filter_bottom_sheet.dart` | Bottom sheet filter kategori |
| `widgets/venue_map_viewer.dart` | Denah venue dengan `InteractiveViewer` |
| `screens/home_events_screen.dart` | Halaman utama dengan 3 tab (`NavigationBar`) |
| `screens/event_registration_screen.dart` | Formulir pendaftaran bervalidasi |
| `screens/registered_tickets_screen.dart` | Daftar tiket dan pembatalan |

## Cara Menjalankan

**Prasyarat:** Flutter SDK sudah terpasang (disarankan versi 3.27 atau lebih baru). Cek dengan `flutter doctor`.

```bash
# 1. Ambil source code
git clone <url-repository-anda>
cd tugas_sesi_5

# 2. Unduh dependensi
flutter pub get

# 3. Jalankan di Chrome
flutter run -d chrome
```

Untuk emulator atau HP, jalankan `flutter devices` lalu `flutter run -d <id-perangkat>`.

> Jika folder `android/`, `ios/`, atau `web/` belum ada (misalnya hanya `lib/` dan `pubspec.yaml` yang dikirim), buat dulu dengan `flutter create tugas_sesi_5`, salin `lib/` dan `pubspec.yaml` ke dalamnya, lalu lanjutkan dari langkah 2.

## Catatan Teknis

- Tidak memakai package pihak ketiga selain bawaan Flutter.
- Data seminar bersifat contoh dan tersimpan di memori. Tiket yang sudah didaftarkan akan hilang saat aplikasi dimuat ulang.
- Tanggal acara dihitung relatif terhadap hari ini, sehingga selalu valid untuk pemilih tanggal.
- Poster dan denah digambar dengan widget Flutter (tanpa file gambar), jadi tidak perlu menambah aset.
- Pencegahan overflow memakai `Expanded`, `Wrap`, `SingleChildScrollView`, `ConstrainedBox`, serta pembatasan teks (`maxLines` dan `ellipsis`).

## Screenshot

| Daftar seminar | Filter kategori |
|---|---|
<img width="1920" height="1080" alt="Screenshot 2026-11-27 221657" src="https://github.com/user-attachments/assets/20703cf9-9bcf-4e12-a737-1e18e3328d90" />
<img width="1920" height="1080" alt="Screenshot 2026-11-28 095040" src="https://github.com/user-attachments/assets/bbd7ec41-863d-4307-b57c-216a1c908e8c" />


| Galeri poster | Denah venue |
|---|---|
<img width="1920" height="1080" alt="Screenshot 2026-11-28 094940" src="https://github.com/user-attachments/assets/72671c68-9ad0-4b06-a434-eb5b29fd05b8" />
<img width="1920" height="1080" alt="Screenshot 2026-11-28 094954" src="https://github.com/user-attachments/assets/661f3d99-500a-4ba1-a08e-42cef51f2c1c" />


| Formulir (atas) | Formulir (bawah) |
|---|---|
<img width="1920" height="1080" alt="Screenshot 2026-11-28 095251" src="https://github.com/user-attachments/assets/e0be92ea-b09c-4c80-9814-42a9ad5aeec8" />
<img width="1920" height="1080" alt="Screenshot 2026-11-28 095314" src="https://github.com/user-attachments/assets/57270c6c-728f-499d-a135-f071fc4b59d9" />


| Validasi formulir | Tiket terdaftar |
|---|---|
<img width="1920" height="1080" alt="Screenshot 2026-11-28 095326" src="https://github.com/user-attachments/assets/6986d7cd-70fa-49d6-af27-4ff55a0bf0e6" />


| Dialog pembatalan | Tiket kosong |
|---|---|
<img width="1920" height="1080" alt="Screenshot 2026-11-28 095346" src="https://github.com/user-attachments/assets/538e79a2-e959-46d4-943c-bebe819fefcb" />
<img width="1920" height="1080" alt="Screenshot 2026-11-28 095358" src="https://github.com/user-attachments/assets/50ed66a6-3c14-4f02-98b4-2552ee5d845e" />

**Flutter Inspector**
<img width="1920" height="1080" alt="Screenshot 2026-11-28 101221" src="https://github.com/user-attachments/assets/b341e98d-ec9c-41eb-a8a4-524e3422a724" />
<img width="1920" height="1080" alt="Screenshot 2026-11-28 101251" src="https://github.com/user-attachments/assets/3b230e03-ac81-4124-99e6-67843fa38668" />

| Widget tree | Properti Row | Flex explorer |
|---|---|---|
| ![Widget tree](screenshots/11-inspector-widget-tree.jpg) | ![Properti Row](screenshots/12-inspector-row.jpg) | ![Flex explorer](screenshots/13-inspector-flex-explorer.jpg) |

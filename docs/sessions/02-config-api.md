# Sesi 2 — Konfigurasi & API Key (`.env`)

**Branch:** `step-2-config-api`
**Durasi:** 60 menit
**Tujuan:** paham kenapa API key jangan ditulis langsung di kode, dan bisa
membaca nilai dari file `.env`.

---

## Konsep (10 menit)

API key itu seperti **kunci rumah**. Kalau ditulis langsung di kode lalu di-push
ke GitHub, semua orang bisa pakai kunci kamu. Solusinya: simpan di file `.env`
yang **tidak ikut di-commit**, dan sediakan `.env.example` sebagai contoh.

| File | Di-commit? | Isi |
|---|---|---|
| `.env` | ❌ tidak (rahasia) | API key asli |
| `.env.example` | ✅ ya | contoh, isinya kosong |

---

## File yang dibahas

- `pubspec.yaml` — tambah dependency `flutter_dotenv`, daftarkan `.env` di `assets`.
- `.env.example` — contoh variabel yang dibutuhkan.
- `lib/main.dart` — `await dotenv.load(fileName: ".env")`.

## Langkah live coding

1. Tambah `flutter_dotenv` di `pubspec.yaml`, lalu `flutter pub get`.
2. Daftar aset:
   ```yaml
   flutter:
     assets:
       - .env
   ```
3. Copy `.env.example` → `.env`, isi API key dari OMDb.
4. Di `main.dart`:
   ```dart
   WidgetsFlutterBinding.ensureInitialized();
   await dotenv.load(fileName: ".env");
   ```
5. Tampilkan satu nilai dari `.env` ke layar untuk membuktikan kebaca.

## Tantangan

- Tambah variabel baru di `.env` (misal `APP_NAME`), tampilkan di layar.
- Hapus `.env` sementara → lihat error yang muncul → buat lagi.

## Definition of Done

- [ ] Nilai dari `.env` tampil di layar.
- [ ] `.env` ada di `.gitignore`, `.env.example` ikut ter-commit.
- [ ] Mahasiswa paham mengapa API key tidak boleh di-commit.

## Error yang sering muncul

- `Unable to load asset: ".env"` → file `.env` belum ada / belum didaftarkan di
  `assets` / lupa `flutter pub get`.
- Perubahan `.env` tidak kebaca → **stop lalu jalankan ulang** (bukan hot reload).

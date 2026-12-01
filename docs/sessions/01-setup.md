# Sesi 1 — Setup & Kenalan Arsitektur

**Branch:** `step-1-setup`
**Durasi:** 60–75 menit
**Tujuan:** semua mahasiswa bisa menjalankan aplikasi, dan paham *kenapa* kita
memisahkan kode (MVVM) sebelum menulis kode fitur.

---

## Konsep (10 menit)

### Masalah dulu, baru solusi
Bayangkan semua kode ditaruh di satu file `main.dart`: ambil data internet, atur
tampilan, atur tombol — campur jadi satu. Begitu fitur nambah, file ini jadi
"gudang" yang susah dicari dan susah dites.

**MVVM** memecahnya jadi 3 peran:

| Bagian | Tugas | Di project ini |
|---|---|---|
| **View** | Yang kelihatan di layar | folder `views/` |
| **ViewModel** | Otak tampilan: state, loading, error | folder `view_models/` |
| **Model** | Bentuk data + akses data | `models/`, `data/` |

Analogi: **View = etalase toko**, **ViewModel = kasir** yang ngatur etalase, dan
**Model/Repository = gudang + supplier** tempat barang sebenarnya.

> Di sesi ini kita belum bikin fitur. Tujuannya naik ke lantai dasar dulu.

---

## File yang dibahas

- `pubspec.yaml` — daftar dependency (paket) project.
- `lib/main.dart` — titik masuk aplikasi. Ada `runApp()`.

## Langkah live coding

1. `flutter pub get` — ambil semua paket.
2. `flutter run -d chrome` — jalankan di browser.
3. Cobain **hot reload**: ubah satu teks, simpan, lihat langsung berubah tanpa
   restart aplikasi.
4. Buka `lib/main.dart`, tunjuk baris `runApp(const MyApp())`.
5. Jelaskan: "Mulai besok, isi file ini kita ganti jadi aplikasi film."

## Tantangan

- Ganti teks/ikon di layar, lalu simpan dan pastikan **hot reload** bekerja.
- Jalankan di device lain kalau ada (`flutter devices`).

## Definition of Done

- [ ] `flutter doctor` tidak ada error merah.
- [ ] `flutter run -d chrome` membuka aplikasi.
- [ ] Mahasiswa bisa menjelaskan beda **hot reload** vs **hot restart**.

## Error yang sering muncul

- `flutter: command not found` → Flutter belum masuk PATH, restart terminal.
- `No devices found` → jalankan `flutter devices`, atau pakai `-d chrome`.

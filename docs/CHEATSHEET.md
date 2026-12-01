# Cheat Sheet — Error Umum & Solusi Cepat

Kumpulan masalah yang **paling sering** muncul waktu ngoding project ini.
Urutannya dari yang paling sering.

---

## 1. "Data kosong" / "Gagal koneksi ke server" / film tidak muncul

**Penyebab nomor satu:** `API_KEY` di `.env` kosong atau salah.

Cek cepat:
1. Buka `.env`, pastikan `API_KEY=` ada isinya (8 karakter dari OMDb).
2. Pastikan key sudah **aktif** lewat email dari OMDb.
3. **Stop lalu jalankan ulang** aplikasi (bukan hot reload), karena `.env`
   dibaca saat aplikasi start.

Tes lewat browser:
```
https://www.omdbapi.com/?apikey=KEY_KAMU&s=batman
```
Kalau muncul `"Response":"True"` berarti key valid.

---

## 2. Perubahan `.env` tidak kebaca

`.env` itu **asset**, jadi:
- **Hot reload: TIDAK cukup.**
- Harus **stop** (`q` / Ctrl+C) lalu `flutter run` lagi.

---

## 3. Sudah rebuild tapi web masih versi lama (poster/kode tidak berubah)

Flutter web memasang **service worker** yang menyimpan cache lama.

Solusi (pilih salah satu):
1. Buka di **port baru**: `flutter run -d chrome --web-port 8080`
2. **Ctrl+Shift+R** (hard reload).
3. DevTools → **Application → Service Workers → Unregister**, lalu
   **Application → Storage → Clear site data**.

---

## 4. Poster tidak muncul padahal judul film ada

- Cek DevTools → **Network**: request ke `m.media-amazon.com` harus **200**.
- Kalau status 403/blocked → gambar kena proteksi. Pakai `dummyjson` sebagai
  placeholder, atau ganti URL poster.
- Kalau pakai Flutter web dan gambar dari server tanpa CORS, `Image.network`
  bisa gagal decode. (Untuk OMDb/Amazon biasanya aman.)

---

## 5. Error `Unable to load asset: ".env"`

- File `.env` belum ada → copy dari `.env.example`.
- `.env` belum didaftarkan di `pubspec.yaml` bagian `assets`.
- Lupa `flutter pub get` setelah edit `pubspec.yaml`.

---

## 6. `null check operator used on a null value`

Artinya kamu akses `data.value!` padahal datanya masih `null` (belum selesai loading).

Solusi: selalu cek dulu:
```dart
if (controller.isLoading.value) return ...;
if (controller.data.value == null) return ...;
```

---

## 7. Error Hero: "multiple heroes share the same tag"

Ada dua `Hero` dengan tag sama di satu layar. Pakai tag yang unik, misal
`imdbID` film (bukan judul, karena judul bisa kembar).

---

## 8. Layar tidak berubah padahal data sudah di-update

- Lupa bungkus widget dengan `Obx(() => ...)`.
- State belum pakai `.obs`.

---

## 9. `controller not found` / `Get.find` gagal

Controller belum didaftarkan di **binding** (`AppPages`). Daftarkan dengan
`Get.lazyPut(() => MovieController(...))`.

---

## 10. Perintah Flutter yang sering dipakai

```bash
flutter doctor            # cek setup
flutter pub get           # ambil dependency
flutter run -d chrome     # jalan di browser
flutter run -d windows    # jalan di desktop
flutter devices           # lihat device
flutter analyze           # cek error/warning kode
flutter clean             # bersihkan build (kalau aneh-aneh)
flutter build web         # build versi web
flutter build apk         # build android
```

> Tips: kalau bingung dan error-nya aneh, coba `flutter clean` lalu `flutter pub get`
> lalu jalankan ulang. Sering beres.

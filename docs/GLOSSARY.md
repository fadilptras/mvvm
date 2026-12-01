# Glossary — Kamus Istilah

Istilah-istilah yang dipakai di project ini, dijelaskan dengan bahasa sehari-hari.

---

**MVVM (Model–View–ViewModel)**
Pola membagi kode jadi 3 peran: View (tampilan), ViewModel (otak tampilan),
Model (data). Tujuannya biar kode rapi dan gampang diubah.

**View**
Bagian yang kelihatan di layar (tombol, teks, gambar). Di project ini: folder
`lib/views/`.

**ViewModel / Controller**
Otak di balik tampilan. Menyimpan state (loading, error, data) dan menyiapkan
data buat View. Di project ini: folder `lib/view_models/`.

**Model**
Cetakan bentuk data, misal `Movie` dengan `title`, `year`, `poster`. Di project
ini: folder `lib/models/`.

**Repository**
Perantara antara ViewModel dan sumber data. Tugasnya "mengrapikan" data mentah
jadi object yang siap dipakai.

**Service**
Bagian yang benar-benar menghubungi internet/API. Mengembalikan JSON mentah.

**Usecase / Domain layer**
Tempat logic bisnis yang lebih rumit (contoh: "cari film serupa berdasarkan
genre"). Dipanggil oleh ViewModel.

**Dependency Injection (DI)**
Cara menyiapkan object otomatis supaya tidak perlu `new` manual di banyak
tempat. Di sini pakai GetX (`Get.lazyPut`, `Get.find`).

**Binding**
Tempat mendaftarkan object (Service, Repository, Controller) ke GetX supaya
tersedia saat halaman dibuka.

**State**
"Kondisi sekarang" dari sebuah tampilan: loading, error, atau ada data.

**Reactive / Observable (`.obs`)**
Nilai yang bisa "dipantau". Kalau berubah, UI otomatis ikut update.

**`Obx`**
Widget pembungkus yang mendengarkan perubahan `.obs` dan membangun ulang UI-nya.

**GetX**
Library untuk state management, navigasi, dan DI sekaligus.

**Route**
Alamat sebuah halaman, misal `/` (home) dan `/detail`.

**JSON**
Format teks untuk tukar data, mirip `Map` di Dart: `{ "Title": "Batman" }`.

**`factory` (constructor)**
Cara membuat object lewat proses khusus, misal `Movie.fromJson(json)` yang
mengubah JSON jadi object `Movie`.

**API key**
"Kunci" untuk mengakses sebuah layanan (di sini OMDb). Rahasia, simpan di `.env`.

**`.env`**
File berisi variabel rahasia (API key, URL). **Tidak boleh di-commit.**

**CORS**
Aturan browser soal boleh-tidaknya mengambil resource dari domain lain. Sering
bikin gambar/API gagal di web padahal di HP aman.

**Hot reload vs hot restart**
- *Hot reload*: ubah tampilan tanpa kehilangan state.
- *Hot restart*: mulai ulang aplikasi dari awal (dibutuhkan untuk perubahan
  `.env`, init, dll).

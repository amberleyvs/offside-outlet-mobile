# Tugas 7: Elemen Dasar Flutter

**1. Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.**

Widget tree adalah struktur hierarki yang menggambarkan bagaimana widget disusun dalam aplikasi Flutter.  
Setiap elemen di layar (teks, tombol, kolom, dll) adalah widget, dan semua widget saling bersarang (nested).

- **Parent (induk):** Widget yang membungkus atau berisi widget lain.
- **Child (anak):** Widget yang berada di dalam parent.

Pada proyek ini contohnya `Scaffold` adalah parent yang memiliki child `AppBar` dan `body`.  
Lalu `body` berisi `Column → Row → InfoCard → Text`.

Sesuai dengan namanya, strukturnya berbentuk seperti tree atau pohon:

```
MaterialApp
└── Scaffold
    ├── AppBar
    └── Column
        ├── Row
        │    ├── InfoCard
        │    ├── InfoCard
        │    └── InfoCard
        └── GridView
            ├── ItemCard
            ├── ItemCard
            └── ItemCard
```

**2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya.**

- **MaterialApp:** Widget root aplikasi. Mengatur tema, judul, dan halaman awal (`home`).
- **Scaffold:** Menyediakan struktur dasar halaman (`AppBar`, `Body`, `FloatingActionButton`, dsb).
- **AppBar:** Menampilkan header di bagian atas aplikasi dengan judul (“Offside Outlet”).
- **Padding:** Memberikan jarak di sekeliling konten (`EdgeInsets.all(16.0)`).
- **Column:** Menyusun widget secara vertikal (atas ke bawah).
- **Row:** Menyusun widget secara horizontal (samping).
- **InfoCard:** Widget kustom buatanmu untuk menampilkan info nama, NPM, kelas.
- **Card:** Memberi efek seperti kartu (elevasi/bayangan, border melengkung).
- **GridView.count:** Menyusun daftar tombol (`ItemCard`) menjadi grid 3 kolom.
- **ItemCard / ProductCard:** Widget kustom tombol berwarna untuk menampilkan aksi produk.
- **Icon:** Menampilkan ikon seperti inventory, person, add.
- **Text:** Menampilkan teks seperti “All Products” atau “Pilih aksi produk”.
- **InkWell:** Memberikan efek sentuhan dan menangani event `onTap()`.
- **SnackBar:** Muncul sementara di bawah layar untuk memberi notifikasi (“Kamu telah menekan tombol …”).
- **ScaffoldMessenger:** Menampilkan atau menyembunyikan `SnackBar` di layar.

**3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.**

`MaterialApp` adalah widget utama yang membungkus seluruh aplikasi Flutter berbasis Material Design.

**Fungsinya:**
- Mengatur tema warna aplikasi.
- Menyediakan navigasi antar halaman (`Navigator`).
- Menentukan halaman awal aplikasi melalui `home`.
- Menangani localization, routes, dan debug banner.

Widget `MaterialApp` sering jadi root karena menyediakan semua konfigurasi dasar yang dibutuhkan hampir setiap aplikasi Flutter modern.  Tanpa `MaterialApp`, kita tidak bisa memakai widget seperti `Scaffold`, `AppBar`, atau `SnackBar` yang merupakan bagian dari Material Design system.

**4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?**

- **StatelessWidget:** Bersifat tidak berubah (immutable) dan datanya tidak bisa berubah setelah dibuat.  
  Hanya mengimplementasikan metode `build()` untuk menampilkan UI yang statis (misalnya `Text` atau `Icon`).
- **StatefulWidget:** Dirancang untuk data yang bisa berubah (mutable) seiring berjalannya aplikasi.  
  Menggunakan metode `createState()` dan mengandalkan `setState()` untuk memicu pembangunan kembali widget secara selektif dan memperbarui tampilan menjadi dinamis dan interaktif (misalnya `Form` atau `Checkbox`).

Dalam proyek ini saya memakai `StatelessWidget` karena tampilannya tidak berubah secara real-time.

**5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?**

`BuildContext` adalah objek yang menyimpan informasi lokasi widget di dalam widget tree.  
Dengan `BuildContext`, Flutter mengetahui posisi widget berada dalam hierarki, tema atau `ThemeData` apa yang berlaku, dan akses ke widget induk seperti `Scaffold` atau `Navigator`.

**6. Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".**

Hot Reload dan Hot Restart adalah dua fitur utama Flutter yang mempercepat proses pengembangan aplikasi.
Hot Reload digunakan untuk menerapkan perubahan kecil secara cepat, seperti mengubah teks, warna, atau tata letak (layout), tanpa menghapus state atau data yang sedang aktif pada aplikasi. Artinya, jika sedang berada pada suatu halaman dengan data tertentu, data tersebut tetap dipertahankan setelah reload dilakukan. Prosesnya sangat cepat karena hanya memperbarui kode UI yang berubah.
Sebaliknya, Hot Restart digunakan untuk memulai ulang seluruh aplikasi dari awal. Semua state widget akan dihapus dan aplikasi dijalankan kembali seperti saat pertama kali dijalankan. Fitur ini biasanya digunakan ketika terjadi perubahan besar pada struktur kode atau variabel global, karena memastikan aplikasi memuat ulang seluruh logika dan data dari awal.
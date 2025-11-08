# Tugas 7: Elemen Dasar Flutter

I need your help with the following content:

---

**1. Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.**

Widget tree adalah struktur hierarki yang menggambarkan bagaimana widget disusun dalam aplikasi Flutter.  
Setiap elemen di layar (teks, tombol, kolom, dll) adalah widget, dan semua widget saling bersarang (nested).

- **Parent (induk):** Widget yang membungkus atau berisi widget lain.  
- **Child (anak):** Widget yang berada di dalam parent.

Pada proyek ini contohnya `Scaffold` adalah parent yang memiliki child `AppBar` dan `body`.  
Lalu `body` berisi `Column → Row → InfoCard → Text`.

---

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

---

**3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.**

`MaterialApp` adalah widget utama yang membungkus seluruh aplikasi Flutter berbasis Material Design.

**Fungsinya:**
- Mengatur tema warna aplikasi.  
- Menyediakan navigasi antar halaman (`Navigator`).  
- Menentukan halaman awal aplikasi melalui `home`.  
- Menangani localization, routes, dan debug banner.

Widget `MaterialApp` sering jadi root karena menyediakan semua konfigurasi dasar yang dibutuhkan hampir setiap aplikasi Flutter modern. Tanpa `MaterialApp`, kita tidak bisa memakai widget seperti `Scaffold`, `AppBar`, atau `SnackBar` yang merupakan bagian dari Material Design system.

---

**4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?**

- **StatelessWidget:** Bersifat tidak berubah (immutable) dan datanya tidak bisa berubah setelah dibuat.  
  Hanya mengimplementasikan metode `build()` untuk menampilkan UI yang statis (misalnya `Text` atau `Icon`).  
- **StatefulWidget:** Dirancang untuk data yang bisa berubah (mutable) seiring berjalannya aplikasi.  
  Menggunakan metode `createState()` dan mengandalkan `setState()` untuk memicu pembangunan kembali widget secara selektif dan memperbarui tampilan menjadi dinamis dan interaktif (misalnya `Form` atau `Checkbox`).

Dalam proyek ini saya memakai `StatelessWidget` karena tampilannya tidak berubah secara real-time.

---

**5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?**

`BuildContext` adalah objek yang menyimpan informasi lokasi widget di dalam widget tree.  
Dengan `BuildContext`, Flutter mengetahui posisi widget berada dalam hierarki, tema atau `ThemeData` apa yang berlaku, dan akses ke widget induk seperti `Scaffold` atau `Navigator`.

---

**6. Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".**

Hot Reload dan Hot Restart adalah dua fitur utama Flutter yang mempercepat proses pengembangan aplikasi.

- Hot Reload digunakan untuk menerapkan perubahan kecil secara cepat, seperti mengubah teks, warna, atau tata letak (layout), tanpa menghapus state atau data yang sedang aktif pada aplikasi. Artinya, jika sedang berada pada suatu halaman dengan data tertentu, data tersebut tetap dipertahankan setelah reload dilakukan. Prosesnya sangat cepat karena hanya memperbarui kode UI yang berubah.  
- Hot Restart digunakan untuk memulai ulang seluruh aplikasi dari awal. Semua state widget akan dihapus dan aplikasi dijalankan kembali seperti saat pertama kali dijalankan. Fitur ini biasanya digunakan ketika terjadi perubahan besar pada struktur kode atau variabel global, karena memastikan aplikasi memuat ulang seluruh logika dan data dari awal.

---

# Tugas 8: Flutter Navigation, Layouts, Forms, and Input Elements

**1. Jelaskan perbedaan antara Navigator.push() dan Navigator.pushReplacement() pada Flutter. Dalam kasus apa sebaiknya masing-masing digunakan pada aplikasi Football Shop kamu?**

Perbedaan utama:
- `Navigator.push()` menambahkan halaman baru di atas navigation stack. Pengguna masih bisa kembali ke halaman sebelumnya dengan tombol Back.  
- `Navigator.pushReplacement()` mengganti halaman yang aktif dengan halaman baru. Halaman lama dikeluarkan dari stack, jadi tidak bisa kembali ke sana.

Contoh:
- Pakai `Navigator.push()` saat aksi yang memang perlu “jalan pulang”. Misalnya, dari drawer pilih Add Product → masuk ke form → setelah submit, pengguna bisa menekan Back untuk kembali ke halaman utama.  
- Pakai `Navigator.pushReplacement()` untuk perpindahan antarmenu utama supaya stack tidak menumpuk. Misalnya, dari drawer pilih Home → halaman utama langsung menggantikan halaman sekarang, jadi tidak ada banyak “Home” berlapis di stack.

---

**2. Bagaimana kamu memanfaatkan hierarchy widget seperti Scaffold, AppBar, dan Drawer untuk membangun struktur halaman yang konsisten di seluruh aplikasi?**

- `Scaffold` jadi “tulang punggung” tiap halaman. tempat standar untuk AppBar, body, Drawer, dan komponen lain. Hasilnya, struktur UI konsisten di seluruh aplikasi.  
- `AppBar` di bagian atas Scaffold yang menampilkan judul/branding dan aksi (icon search, add, dsb.).
- `Drawer` sebagai navigasi utama yang berisi tautan antar‐halaman
- `pushReplacement` untuk pindah antar halaman utama supaya stack tetap bersih.

Contoh:
```dart
Scaffold(
  appBar: AppBar(
    title: Text('Football Shop'),
    backgroundColor: Theme.of(context).colorScheme.primary,
  ),
  drawer: LeftDrawer(), // widget drawer
  body: ... // content
)
```

---

**3. Dalam konteks desain antarmuka, apa kelebihan menggunakan layout widget seperti Padding, SingleChildScrollView, dan ListView saat menampilkan elemen-elemen form? Berikan contoh penggunaannya dari aplikasi kamu.**

- `Padding` memberikan jarak di sekitar widget, membuat tampilan lebih rapi dan nyaman untuk disentuh.  
- `SingleChildScrollView` membuat form bisa di-scroll, sehingga semua field tetap bisa diakses meski layar kecil.  
- `ListView` cocok untuk menampilkan daftar widget yang dinamis, misal banyak field atau daftar produk.

Contoh:
```dart
SingleChildScrollView(
  child: Padding(
    padding: EdgeInsets.all(8.0),
    child: Column(
      children: [
        TextFormField(...), // nama Produk
        SizedBox(height: 8),
        TextFormField(...), // harga
        // ...field lainnya
      ],
    ),
  ),
)
```

---

**4. Bagaimana kamu menyesuaikan warna tema agar aplikasi Football Shop memiliki identitas visual yang konsisten dengan brand toko?**

- Warna utama dan properti tema diatur di `ThemeData` pada `MaterialApp`.  
- Menggunakan warna utama brand untuk `primarySwatch` dan background AppBar.  
- Terapkan skema warna ke tombol, ikon, dan highlight agar konsisten.

Contoh:
```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF2563EB), // Biru brand
      foregroundColor: Colors.white,
    ),
    // ...pengaturan tema lain
  ),
  home: MyHomePage(...),
)
```
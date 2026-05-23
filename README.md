# Praktikum PAB 2023 - Welcome Page Flutter

Project ini merupakan latihan awal pembuatan tampilan aplikasi menggunakan Flutter. Tampilan yang dibuat adalah halaman pembuka sederhana yang berisi teks sambutan, NIM, gambar ilustrasi, nama mahasiswa, dan tombol masuk.

Project ini dikerjakan secara bertahap agar setiap bagian kode dapat dipahami dengan baik, mulai dari membuat project Flutter, mengatur struktur folder, menambahkan asset gambar, membuat tampilan utama, hingga menjalankan aplikasi pada emulator.

---

## Identitas

- Nama: Alexandros Saputra
- NIM: 1462300235
- Mata Kuliah: Praktikum PAB
- Tahun: 2023

---

## Tujuan Project

Tujuan dari project ini adalah membuat halaman awal aplikasi Flutter dengan tampilan sederhana dan rapi. Melalui project ini, saya belajar beberapa konsep dasar dalam Flutter, yaitu:

1. Membuat project Flutter baru.
2. Memahami fungsi `main()` sebagai titik awal program.
3. Menggunakan `MaterialApp` sebagai kerangka utama aplikasi.
4. Menggunakan `Scaffold` sebagai struktur halaman.
5. Menyusun tampilan secara vertikal menggunakan `Column`.
6. Menampilkan teks menggunakan widget `Text`.
7. Mengatur jarak antar elemen menggunakan `SizedBox` dan `Spacer`.
8. Menampilkan gambar dari folder asset menggunakan `Image.asset`.
9. Membuat tombol menggunakan `ElevatedButton`.

---

## Tahap 1: Membuat Project Flutter

Tahap pertama yang dilakukan adalah membuat project Flutter baru melalui terminal.

Perintah yang digunakan:

```bash
flutter create pertemuan1
```

Setelah project berhasil dibuat, saya masuk ke folder project dengan perintah:

```bash
cd pertemuan1
```

Kemudian project dibuka menggunakan Visual Studio Code:

```bash
code .
```

Setelah project terbuka, file utama yang digunakan untuk menulis kode aplikasi berada pada folder:

```text
lib/main.dart
```

---

## Tahap 2: Memahami Struktur Awal Project

Setelah project dibuat, struktur folder Flutter secara umum terdiri dari beberapa folder dan file penting.

Struktur project yang digunakan adalah sebagai berikut:

```text
pertemuan1/
│
├── android/
├── assets/
│   └── images/
│       └── img1.png
│
├── lib/
│   └── main.dart
│
├── pubspec.yaml
└── README.md
```

Keterangan:

- `android/` berisi konfigurasi untuk menjalankan aplikasi di perangkat Android.
- `lib/main.dart` adalah file utama tempat kode aplikasi ditulis.
- `assets/images/img1.png` adalah gambar yang digunakan pada halaman aplikasi.
- `pubspec.yaml` digunakan untuk mengatur konfigurasi project, termasuk mendaftarkan asset gambar.
- `README.md` digunakan untuk menjelaskan tahapan pengerjaan project.

---

## Tahap 3: Menyiapkan File main.dart

Tahap berikutnya adalah membuka file:

```text
lib/main.dart
```

File ini digunakan sebagai tempat utama untuk menulis kode aplikasi Flutter.

Pada awalnya, kode bawaan dari Flutter dapat dihapus atau disesuaikan. Setelah itu, saya mulai membuat struktur dasar aplikasi dari fungsi `main()`.

```dart
void main() {
  runApp(const MyApp());
}
```

Fungsi `main()` merupakan titik awal ketika aplikasi dijalankan. Di dalam fungsi tersebut, `runApp()` digunakan untuk menjalankan widget utama aplikasi, yaitu `MyApp`.

---

## Tahap 4: Membuat Widget Utama Aplikasi

Setelah membuat fungsi `main()`, tahap berikutnya adalah membuat class `MyApp`.

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});
}
```

Class `MyApp` dibuat sebagai widget utama aplikasi. Pada project ini, `MyApp` menggunakan `StatelessWidget` karena tampilan yang dibuat masih bersifat statis dan belum membutuhkan perubahan data secara langsung.

Di dalam `MyApp`, saya menggunakan `MaterialApp`.

```dart
return MaterialApp(
  debugShowCheckedModeBanner: false,
  title: 'Praktikum PAB',
  home: const WelcomePage(),
);
```

Penjelasan:

- `debugShowCheckedModeBanner: false` digunakan untuk menghilangkan label debug di pojok kanan atas aplikasi.
- `title: 'Praktikum PAB'` digunakan sebagai judul aplikasi.
- `home: const WelcomePage()` digunakan untuk menentukan halaman pertama yang akan ditampilkan.

---

## Tahap 5: Membuat Halaman WelcomePage

Setelah membuat widget utama, saya membuat halaman baru bernama `WelcomePage`.

```dart
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});
}
```

Halaman ini digunakan sebagai tampilan utama aplikasi. Karena halaman belum memiliki perubahan data atau interaksi yang kompleks, maka digunakan `StatelessWidget`.

Pada bagian ini, saya menggunakan `Scaffold` sebagai kerangka utama halaman.

```dart
return Scaffold(
  backgroundColor: Colors.white,
);
```

`Scaffold` berfungsi sebagai struktur dasar halaman Flutter. Pada project ini, warna latar belakang dibuat putih agar sesuai dengan desain tampilan yang ingin dibuat.

---

## Tahap 6: Mengatur Area Tampilan dengan SafeArea, Center, dan Column

Setelah membuat `Scaffold`, saya mulai mengatur isi halaman pada bagian `body`.

```dart
body: SafeArea(
  child: Center(
    child: Column(
      children: [],
    ),
  ),
),
```

Widget yang digunakan pada tahap ini adalah:

- `SafeArea`, agar tampilan tidak tertutup oleh status bar atau area sistem perangkat.
- `Center`, agar elemen berada di tengah secara horizontal.
- `Column`, agar elemen-elemen tampilan tersusun dari atas ke bawah.

Penggunaan `Column` sesuai dengan desain halaman, karena semua komponen seperti teks, NIM, gambar, nama, dan tombol disusun secara vertikal.

---

## Tahap 7: Menambahkan Teks Sambutan

Tahap berikutnya adalah menambahkan teks sambutan di bagian atas halaman.

```dart
Text(
  'Welcome to',
  style: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  ),
),
```

Teks `Welcome to` dibuat lebih tebal menggunakan `FontWeight.bold`.

Kemudian saya menambahkan teks kedua:

```dart
Text(
  'PRAKTIKUM PAB 2023',
  style: TextStyle(
    fontSize: 18,
  ),
),
```

Teks ini digunakan sebagai keterangan kegiatan praktikum.

---

## Tahap 8: Mengatur Jarak Antar Elemen

Agar tampilan tidak terlalu rapat, saya menggunakan widget `SizedBox`.

Contoh penggunaan:

```dart
SizedBox(height: 40),
```

`SizedBox(height: 40)` digunakan untuk memberikan jarak vertikal sebesar 40 pixel.

Pada project ini, `SizedBox` digunakan beberapa kali untuk mengatur jarak antara teks sambutan, NIM, gambar, nama, dan tombol.

---

## Tahap 9: Menambahkan NIM

Setelah teks sambutan, saya menambahkan NIM menggunakan widget `Text`.

```dart
Text(
  '1462300235',
  style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
  ),
),
```

NIM dibuat dengan ukuran font yang lebih kecil, tetapi tetap ditebalkan agar terlihat jelas.

---

## Tahap 10: Menyiapkan Gambar pada Folder Asset

Sebelum gambar dapat ditampilkan di aplikasi, saya membuat folder asset terlebih dahulu.

Folder yang dibuat adalah:

```text
assets/images/
```

Kemudian gambar dimasukkan ke dalam folder tersebut dengan nama:

```text
img1.png
```

Sehingga lokasi gambar menjadi:

```text
assets/images/img1.png
```

Penamaan file dibuat sederhana, menggunakan huruf kecil dan tanpa spasi agar lebih mudah dipanggil di dalam kode.

---

## Tahap 11: Mendaftarkan Asset di pubspec.yaml

Agar gambar dapat dibaca oleh Flutter, gambar harus didaftarkan di file `pubspec.yaml`.

Pada bagian `flutter`, saya menambahkan kode berikut:

```yaml
flutter:
  uses-material-design: true

  assets:
    - assets/images/
```

Bagian ini penting karena jika asset tidak didaftarkan, Flutter tidak dapat menemukan gambar dan akan muncul error seperti asset not found.

Setelah mengubah `pubspec.yaml`, saya menjalankan perintah:

```bash
flutter pub get
```

Perintah tersebut digunakan agar Flutter membaca ulang konfigurasi asset yang sudah ditambahkan.

---

## Tahap 12: Menampilkan Gambar di Halaman

Setelah asset didaftarkan, gambar ditampilkan menggunakan widget `Image.asset`.

```dart
Image.asset(
  'assets/images/img1.png',
  width: 220,
  height: 220,
  fit: BoxFit.contain,
),
```

Penjelasan:

- `Image.asset()` digunakan untuk menampilkan gambar dari folder asset.
- `'assets/images/img1.png'` adalah lokasi gambar yang dipanggil.
- `width: 220` digunakan untuk mengatur lebar gambar.
- `height: 220` digunakan untuk mengatur tinggi gambar.
- `fit: BoxFit.contain` digunakan agar gambar tetap proporsional dan tidak terpotong.

---

## Tahap 13: Menambahkan Nama Mahasiswa

Setelah gambar, saya menambahkan nama mahasiswa.

```dart
Text(
  'Alexandros Saputra',
  style: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  ),
),
```

Nama dibuat dengan ukuran font yang lebih besar dan tebal agar terlihat jelas sebagai identitas pada halaman.

---

## Tahap 14: Mengatur Posisi Tombol dengan Spacer

Sebelum menambahkan tombol, saya menggunakan widget `Spacer`.

```dart
Spacer(),
```

`Spacer` digunakan untuk memberikan ruang kosong fleksibel. Pada project ini, `Spacer` membantu mendorong tombol agar berada di bagian bawah halaman.

Dengan adanya `Spacer`, posisi tombol menjadi lebih mirip dengan desain yang dijadikan acuan.

---

## Tahap 15: Membuat Tombol Masuk

Tahap terakhir pada tampilan adalah menambahkan tombol `Masuk`.

```dart
SizedBox(
  width: 230,
  height: 55,
  child: ElevatedButton(
    onPressed: () {
      print('Tombol Masuk ditekan');
    },
    child: Text('Masuk'),
  ),
),
```

Penjelasan:

- `SizedBox` digunakan untuk mengatur ukuran tombol.
- `width: 230` digunakan untuk mengatur lebar tombol.
- `height: 55` digunakan untuk mengatur tinggi tombol.
- `ElevatedButton` digunakan untuk membuat tombol.
- `onPressed` digunakan untuk menentukan aksi ketika tombol ditekan.
- `print('Tombol Masuk ditekan')` digunakan untuk menampilkan pesan pada console ketika tombol diklik.

Pada tahap ini, tombol belum diarahkan ke halaman lain. Tombol hanya menampilkan pesan di console sebagai bentuk latihan interaksi dasar.

---

## Tahap 16: Menjalankan Aplikasi

Setelah semua kode selesai dibuat, aplikasi dijalankan menggunakan emulator Android.

Perintah yang digunakan:

```bash
flutter run -d emulator-5554
```

Jika tidak memilih device tertentu, aplikasi juga dapat dijalankan dengan perintah:

```bash
flutter run
```

Apabila terjadi masalah pada asset gambar, beberapa langkah yang dapat dilakukan adalah:

```bash
flutter pub get
```

Jika masih bermasalah, dapat menjalankan:

```bash
flutter clean
flutter pub get
flutter run
```

---

## Kode Program

Berikut adalah kode lengkap pada file `lib/main.dart`.

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum PAB',
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 40),

              Text(
                'Welcome to',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'PRAKTIKUM PAB 2023',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              SizedBox(height: 50),

              Text(
                '1462300235',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 25),

              Image.asset(
                'assets/images/img1.png',
                width: 220,
                height: 220,
                fit: BoxFit.contain,
              ),

              SizedBox(height: 35),

              Text(
                'Alexandros Saputra',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Spacer(),

              SizedBox(
                width: 230,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    print('Tombol Masuk ditekan');
                  },
                  child: Text('Masuk'),
                ),
              ),

              SizedBox(height: 45),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## Hasil Akhir

Setelah project dijalankan, aplikasi menampilkan halaman pembuka dengan komponen berikut:

1. Teks `Welcome to`.
2. Teks `PRAKTIKUM PAB 2023`.
3. NIM `1462300235`.
4. Gambar ilustrasi.
5. Nama `Alexandros Saputra`.
6. Tombol `Masuk`.

Ketika tombol `Masuk` ditekan, pesan berikut akan muncul pada console:

```text
Tombol Masuk ditekan
```

---

## Kesimpulan

Project ini dikerjakan secara bertahap mulai dari membuat project Flutter, memahami struktur folder, menyiapkan file utama, membuat layout halaman, menambahkan teks, menampilkan gambar dari asset, hingga membuat tombol sederhana.

Melalui project ini, saya memahami bahwa tampilan Flutter dibangun menggunakan susunan widget. Setiap bagian tampilan, seperti teks, gambar, jarak, dan tombol, dibuat menggunakan widget tertentu. Project ini menjadi dasar untuk memahami pembuatan antarmuka aplikasi sebelum masuk ke tahap yang lebih lanjut, seperti navigasi halaman dan pengolahan data pengguna.
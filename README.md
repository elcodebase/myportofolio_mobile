# myportofolio_mobile

[![CI](https://github.com/elcodebase/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/elcodebase/myportofolio_mobile/actions/workflows/main.yaml)

Aplikasi mobile portofolio pribadi berbasis Flutter (Pemrograman Berbasis Platform).
Halaman utama menampilkan identitas pemilik (NPM, Nama, Kelas) dan menu aksi
(Lihat Proyek, Tambah Proyek, Lihat Sertifikasi, Tambah Sertifikasi, Logout) yang menampilkan SnackBar saat ditekan.
Daftar proyek dan sertifikasi diambil dari backend Django dan bisa dilihat tanpa login.
Kartu Tambah Proyek dan Tambah Sertifikasi, serta drawer, membuka formulir dengan validasi
yang membutuhkan login sebelum data dikirim ke backend.

## Setup

Backend Django: https://github.com/elcodebase/myportofolio

URL API: https://jehezkiel-jefferson-myportofolio.pws.cs.ui.ac.id/api/v1/

1. Pasang [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Clone repositori ini, lalu jalankan `flutter pub get`.
3. Hasilkan berkas `*.g.dart` dengan `dart run build_runner build --delete-conflicting-outputs`.
4. Jalankan backend di repositori Django:
   ```
   pip install -r requirements.txt
   python manage.py migrate
   python manage.py createsuperuser
   python manage.py runserver
   ```
5. Jalankan aplikasi sesuai target:
   - Emulator Android (default `http://10.0.2.2:8000`): `flutter run`
   - Chrome: `flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000`
   - Perangkat Android fisik: `adb reverse tcp:8000 tcp:8000`, lalu `flutter run --dart-define=API_BASE_URL=http://localhost:8000`
   - Backend yang sudah di-deploy: `flutter run --dart-define=API_BASE_URL=https://jehezkiel-jefferson-myportofolio.pws.cs.ui.ac.id`
6. Login dengan akun superuser Django untuk menambah proyek atau sertifikasi.
7. Cek kualitas kode dengan `dart format .` dan `flutter analyze`.

### Tugas 7

1. widget tree merupakan representasi dari semua widget UI. Pada saat widget parent di rebuild, widget child juga akan ikut di rebuild. 
2. a. StatelessWidget: merupakan widget yang tidak membutuhkan mutable state. Stateless widget berguna ketika UI yang kita gunakan tidak bergantung pada apapun selain konfigurasi informasi di objek itu sendiri & BuildContext dari widget itu sendiri.
b. Scaffold class merupakan widget yang mengimplementasikandasar Material Design untuk struktur layout visual.
c. AppBar merupakan widget yang berfungsi untuk meletakan app bar di bagian atas layar.
d. Text berfungsi untuk menampilkan string teks dengan satu gaya 
e. TextStyle merupakan widget yang mendeskripsikan bagaimana memformat & mewarnai teks
f.Theme merupakan widget yg mendeskripsikan warna & tipografi pilihan dari aplikasi
g.Padding merupakan widget yang memberikan padding kepada anak-anak widgetnya
h. EdgeInsets merupakan wiget yang memberikan jarak untuk sebuah widget yang ada di dalam kotak  dari pinggir 
i. Column merupakan widget yang menampilkan anak-anaknya di array vertikal
j. CrossAxisAlignment mendeskripsikan bagaimana anak widget harus ditempatkan sepanjang cross axis di flex layout
k. Row merupakan widget yang menampilkan anak-anaknya di array horizontal
l. MainAxisAlignment mendeskripsikan bagaimana anak widget harus ditempatkan sepanjang main axis di flex layout
m. SizedBox merupakan widget box dengan ukuran ygg ditentukan
n. Center merupakan widget yang menempatkan anak-anak widgetnya di tengah
o. FontWeight merupakan widget yang menentukan ketebalan font
p. GridView merupakan widget yang membuat layout dengan beberapa tiles di sepanjang cross axis
q. BuildContext merupakan widget yang menghandle lokasi dari widget di widget tree
r. Card merupakan widget yang membuat panel dengan ujung bulat & sebuah bayangan elevasi.
s. Container merupakan widget yang membantu untuk mengkombinasikan pewarnaan, posisi, & ukuran widget
t. MediaQuery membentuk subpohon tempat kueri media mengarah ke data yang diberikan.
v. Material merupakan widget yang mengatur bagaimana visual & bayangan antar widget
w. BorderRadius merupakan widget yang mengatur radius bagi masing-masing border.
x. InkWell merupakan material persegi panjang yyang merespon terhadap sentuhan
y. ScaffoldMessenger mengatur SnackBars & MaterialBanners untuk Scaffold descendant
z. TextAlign mengatur alignment dari teks yg ada
aa. MaterialApp merupakan widget yang menggabungkan beberapa widget yang umum dibutuhkan untuk Material Design Applications
bb. ThemeData mendefinisikan konfigurasi tema visual secara keseluruhan untuk MaterialApp atau widget subtree
cc. ColorScheme merupakan widget yang mencakup 45 warna yang bisa digunakan untuk mengkonfigurasi warna properti
dd. Colors merupakan widget yang bisa digunakan untuk mengatur warna widget dari palet warna

3. MaterialApp merupakan widget yang menggabungkan beberapa widget yang umum dibutuhkan untuk Material Design Applications. Widget ini umum digunakan sebagai root widget kakrena dapat menggabungkan beberapa widget yg umum digunakan. Selain itu, widget ini juga dibangung di atas WidgetsApp dengan menambahkan fungsional yang spesifik secara material desain

4. StatelessWidget & StatefulWdiget memiliki perbedaan dari cara mengatur UI nya. StatefulWidget dapat mendeskripsikan perubahan secara dinamis sedangkan StatelessWidget tidak. StatelessWidget baik untuk digunakan jika kita tidak memerlukan untuk mengganti UI secara dinamis berdasarkan interaksi. StatefulWidget baik digunakan jika UI yang kita buat harus berubah secara dinamis berdasarkan interaksi user & aplikasi.

5. BuildContext merupakan Sebuah pegangan ke lokasi widget dalam pohon widget. Kelas ini menyajikan serangkaian metode yang dapat digunakan dari metode StatelessWidget. Setiap widget memiliki BuildContext-nya sendiri, yang menjadi induk dari widget yang dikembalikan oleh fungsi StatelessWidget.build atau State.build. Secara khusus, ini berarti bahwa di dalam metode build, konteks build dari widget yang memiliki metode build tidak sama dengan konteks build dari widget yang dikembalikan oleh metode build.

6. Hot reload mereload perubahan kode ke VM & membangun ulang widget tree sambil menyimpan state. Hot restart mereload perubahan kode ke VM & membangun ulang widget tree tidak menyimpan state. Kita tidak bisa mengandalkan hot reload ketika kita 
ingin mereset state dari sistem kita karena hot reload tetap menyimpan state sebelumnya. Oleh karena itu, Hot restart & Full restart harus digunakan

### Tugas 8

1. Perbedaan ketiganya ada di cara mereka mengatur tumpukan halaman. Push menaruh halaman baru di atas halaman yang sedang tampil, jadi halaman lama masih ada di bawahnya. Push replacement mengganti halaman yang sedang tampil dengan yang baru, jadi tidak ada halaman lama untuk kembali. Pop membuang halaman paling atas sehingga kita balik ke halaman di bawahnya. Untuk membuka formulir dari kartu aksi saya pakai push, supaya tombol kembali bawaan tetap bisa dipakai. Opsi Home di drawer memakai push replacement ke halaman utama, jadi halaman formulir diganti dengan halaman utama.

2. Semua halaman memakai kerangka yang sama: Scaffold sebagai wadah, AppBar di atas, dan Drawer di samping. Jadi pengguna selalu menemukan menu di tempat yang sama dan tampilannya terasa satu aplikasi. Contoh warna tema: warna utama tema (indigo, dari ColorScheme.fromSeed di main.dart) dipakai di AppBar halaman utama, AppBar halaman formulir edukasi, header drawer, dan tombol Simpan.

3. Formulir saya taruh dalam satu kolom ke bawah karena layar HP sempit, dan itu paling gampang diisi satu per satu. Widget pengatur jarak (padding dan sized box) bikin tiap kolom tidak berdempetan. Widget penggulir dipakai supaya kalau isinya lebih tinggi dari layar, atau tertutup papan ketik, pengguna masih bisa menggulir sampai tombol Simpan.

4. Kunci form menghubungkan tombol Simpan dengan semua kolom di dalam form. Saat Simpan ditekan, kunci itu memicu pengecekan ke setiap aturan validasi, dan kalau ada yang tidak lolos, pesan error muncul di kolom yang bermasalah dan dialog tidak ditampilkan. Contoh yang ditolak: nama institusi yang isinya cuma spasi, atau tanggal selesai yang lebih awal dari tanggal mulai. Memilih jenis input atau papan ketik saja belum cukup karena itu cuma mengatur tampilan, bukan mengecek isinya. Orang tetap bisa mengetik spasi, atau memilih tanggal yang tidak masuk akal.

### Assignment 9

1. Dengan model Certification, nama dan tipe field cukup ditulis sekali. FieldRename.snake mengubah issuedAt dan isVerified menjadi issued_at dan is_verified sesuai serializer DRF. includeToJson: false membuat id tidak ikut dikirim karena UUID dibuat oleh server. Contoh bug yang dicegah: kalau saya mengirim Map mentah dengan kunci isVerified, DRF mengabaikannya tanpa error, sehingga sertifikasi tetap tersimpan sebagai belum terverifikasi.

2. build() bisa dipanggil berkali-kali. Kalau Future dibuat di sana, setiap rebuild mengirim GET baru dan FutureBuilder kembali menampilkan loading. Di initState() request hanya dikirim sekali. ApiClient melempar ApiException supaya kegagalan tidak terlihat seperti daftar kosong. Dengan begitu FutureBuilder bisa menampilkan error dan tombol Retry, dan status 401 bisa dibedakan dari error lain.

3. SessionAuthentication memakai cookie session yang dikirim otomatis oleh browser, sehingga perlu token CSRF. TokenAuthentication memakai token yang dikirim sendiri oleh aplikasi lewat header Authorization, jadi tidak perlu CSRF. Aplikasi Flutter memakai token karena package http tidak mengelola cookie dan CSRF seperti browser. Session tetap diaktifkan karena halaman web Django masih login dengan session.

4. Job build memakai workflow Flutter dari very_good_workflows. Job ini menjalankan build_runner, mengecek format, menjalankan flutter analyze, lalu menjalankan test sekaligus mengecek coverage. Job build_apk baru berjalan setelah build berhasil, lalu membuat APK release dan mengunggahnya sebagai artefak. Berkas *.g.dart diabaikan karena dibuat otomatis dari model. Kalau ikut di-commit, isinya bisa tertinggal dari model dan riwayat Git jadi penuh perubahan otomatis. Karena berkas itu tidak ada di repositori, CI harus menjalankan build_runner dulu agar analyze dan build tidak gagal.

### AI Disclosure
Saya tidak menggunakan AI dalam pengerjaan tugas 7. Seluruh pengerjaan saya lakukan secara manual dengan membaca kode & dokumentasi yang tersedia di website Flutter yang tersedia di https://api.flutter.dev/index.html.

Selain itu saya juga membaca beberapa dokumentasi yg ada di link berikut
https://medium.com/easy-flutter/understanding-stateless-widget-and-stateful-widget-in-flutter-a-comprehensive-guide-1fa5f81510a9

> Keterbatasan AI: tidak tahu karena saya tidak pakai untuk tugas ini
> Perbaikan manual yang dilakukan: Saya mendebug closing tag & bracket yang muncul karena kesalahan ketik, dsb.

### AI Disclosure Tugas 8
Untuk Tugas 8 saya memakai Claude Code. Saya minta dia mengecek kode Tutorial 8, Tugas 7, dan Tutorial 9 

> Keterbatasan AI: dia sempat melaporkan error tampilan di tes yang ternyata cuma karena font bawaan tes lebih lebar dari font asli, jadi perlu dicek lagi, bukan langsung dipercaya.
> Perbaikan manual yang dilakukan: saya mengecek hasilnya dan menyesuaikan isinya sebelum commit. Tes widget juga mencakup isian kosong, hanya spasi, dan isian benar.

### AI Disclosure Tugas 9
Untuk Tugas 9 saya memakai Claude Code.

Strategi prompting: Untuk Tugas 8 saya memakai Claude Code. Saya minta dia mengecek kode Tutorial 10 & Tugas 9

Bagian yang dibantu: model `Certification`, metode GET dan POST di `ApiClient`, halaman daftar dan detail

> Keterbatasan AI: Tes widget buatannya melaporkan overflow di header drawer, padahal hanya karena font bawaan tes, dan beberapa kali gagal karena tesnya sendiri. 
> Keputusan manual: saya memilih Certification supaya Flutter mengikuti skema API yang sudah ada.

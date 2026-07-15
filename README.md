Zennith Stock - by Annisa Firshilla

Flutter Version : 3.44.6
Node.js Version : v22.17.1

Aplikasi manajemen inventaris stok barang dan transaksi penjualan operasional 
menggunakan Flutter (Clean Architecture) di sisi frontend, 
serta Node.js (Express) dan MySQL di sisi backend. 

Fitur-Fitur :
1. Dashboard berisi analisa performa dengan menunjukan top sales, top item, dan top customer,
2. Menu customer untuk melihat data customer serta memiliki search bar.
3. Menu barang memiliki searchbar dan detail barang.
4. Menu sales untuk melihat nama sales yang aktif bekerja.
5. Menu stok masuk untuk melihat data barang masuk.
6. Menu Penjualan untuk melihat data data penjualan.
7. Login sederhana dengan validasi menggunakan @sales.id

Panduan Menjalankan Project
1. Setup Database (MySQL)
- Buat database baru bernama `db_penjualan` di MySQL lokal Anda (XAMPP / phpMyAdmin).
- Import file `db_penjualan.sql` yang berada di folder utama repositori ini ke dalam database tersebut.
2. Menjalankan Backend (Node.js)
- Masuk ke direktori backend: `cd backend`
- Instalasi dependensi modul: `npm install`
- Jalankan server lokal: `npm run dev`
- Server API akan berjalan secara real-time di `http://localhost:3000/api`.
3. Menjalankan Frontend (Flutter)
- Masuk ke direktori frontend: `cd frontend`
- Buka file `lib/core/utils/constants.dart` dan sesuaikan nilai `baseUrl` dengan alamat IP server Anda.
- Unduh dependensi Flutter: `flutter pub get`
- Jalankan aplikasi ke emulator/perangkat fisik: `flutter run`
- Login menggunakan nama@sales.id dan password 1234

# Peminjaman Laboratorium

Aplikasi Java Swing + MySQL untuk mengelola data master laboratorium menggunakan JDBC dan DAO Pattern.

## Teknologi
- Java 8 atau lebih baru
- Maven
- MySQL 8
- IntelliJ IDEA

## Struktur project
```text
PeminjamanLaboratorium/
├── pom.xml
├── database.sql
├── README.md
└── src/main/java/
    ├── Main.java
    ├── config/DatabaseConnection.java
    ├── model/Laboratorium.java
    ├── dao/LaboratoriumDAO.java
    ├── dao/impl/LaboratoriumDAOImpl.java
    ├── gui/LaboratoriumForm.java
    ├── konsol/KonsolLaboratorium.java
    └── uji/
        ├── UjiKoneksi.java
        ├── UjiEntity.java
        ├── UjiCRUD.java
        └── UjiPencarian.java
```

## 1. Persiapan database
1. Jalankan MySQL melalui XAMPP atau server MySQL.
2. Buka phpMyAdmin atau MySQL client.
3. Import file `database.sql`.
4. Jika username/password MySQL berbeda, ubah konstanta di `config/DatabaseConnection.java`.

Konfigurasi default:
- Host: `localhost:3306`
- Database: `peminjaman_laboratorium`
- Username: `root`
- Password: kosong

## 2. Membuka di IntelliJ IDEA
1. Ekstrak ZIP.
2. IntelliJ IDEA → **File → Open**.
3. Pilih folder `PeminjamanLaboratorium` yang berisi `pom.xml`.
4. Pilih **Open as Project** dan tunggu Maven mengunduh MySQL Connector/J.
5. Pastikan Project SDK menggunakan Java 8 atau lebih baru.

## 3. Menjalankan aplikasi
Jalankan class `Main.java` untuk membuka aplikasi GUI.
Untuk menjalankan versi terminal, jalankan `konsol.KonsolLaboratorium`.

## 4. Pengujian
Jalankan satu per satu:
- `uji.UjiKoneksi`
- `uji.UjiEntity`
- `uji.UjiCRUD`
- `uji.UjiPencarian`

`UjiCRUD` menambahkan, mengubah, lalu menghapus data uji. Pastikan database sudah disiapkan.

## 5. Push ke GitHub
Buka Terminal pada folder project, lalu jalankan:
```bash
git init
git add .
git commit -m "Initial commit - aplikasi peminjaman laboratorium"
git branch -M main
git remote add origin https://github.com/USERNAME/NAMA-REPOSITORY.git
git push -u origin main
```
Ganti URL remote dengan URL repository GitHub milikmu.

## Catatan
Project ini mengelola **data master laboratorium** (kode, nama, lokasi, kapasitas, fasilitas). Ini belum mencakup transaksi peminjaman, data peminjam, maupun autentikasi pengguna. Sesuaikan field dan aturan database dengan ERD/ketentuan dosen jika berbeda.

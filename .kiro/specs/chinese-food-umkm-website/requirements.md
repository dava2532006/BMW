# Requirements Document

## Introduction

Website BMW FOOD AND DRINK adalah aplikasi web berbasis Flutter yang dirancang untuk restoran makanan Chinese. Website ini memungkinkan pelanggan untuk melihat menu makanan, mempelajari latar belakang restoran, memesan makanan secara online, dan mengakses layanan catering. Website juga terintegrasi dengan platform delivery seperti GoFood, GrabFood, dan ShopeeFood.

## Glossary

- **Website**: Aplikasi web berbasis Flutter untuk restoran BMW FOOD AND DRINK
- **Menu System**: Sistem yang menampilkan daftar makanan berdasarkan kategori
- **Pop-up Banner**: Iklan yang muncul otomatis saat pertama kali website dibuka
- **Order Button**: Tombol untuk memulai proses pemesanan
- **Delivery Platform Links**: Tautan yang mengarahkan ke aplikasi GoFood, GrabFood, atau ShopeeFood
- **Catering Form**: Formulir untuk pemesanan dalam jumlah banyak
- **About Us Section**: Halaman yang berisi informasi latar belakang restoran

## Requirements

### Requirement 1

**User Story:** Sebagai pengunjung website, saya ingin melihat menu makanan berdasarkan kategori, sehingga saya dapat dengan mudah menemukan jenis makanan yang saya inginkan

#### Acceptance Criteria

1. THE Website SHALL menampilkan kategori menu "Nasi Goreng"
2. THE Website SHALL menampilkan kategori menu "Aneka Mi"
3. THE Website SHALL menampilkan kategori menu "Capcay"
4. THE Website SHALL menampilkan kategori menu "Fu Yung Hai"
5. THE Website SHALL menampilkan kategori menu "Aneka Olahan Ayam"
6. WHEN pengunjung memilih kategori, THE Website SHALL menampilkan daftar item makanan dalam kategori tersebut
7. THE Website SHALL menampilkan nama, deskripsi, dan harga untuk setiap item menu

### Requirement 2

**User Story:** Sebagai pengunjung website, saya ingin melihat informasi tentang restoran, sehingga saya dapat mengetahui latar belakang dan sejarah restoran

#### Acceptance Criteria

1. THE Website SHALL menyediakan halaman "About Us"
2. THE Website SHALL menampilkan latar belakang restoran di halaman "About Us"
3. THE Website SHALL menampilkan sejarah awal berdirinya restoran di halaman "About Us"
4. THE Website SHALL menyediakan navigasi yang jelas menuju halaman "About Us"

### Requirement 3

**User Story:** Sebagai pengunjung website, saya ingin melihat promosi gratis ongkir saat pertama kali membuka website, sehingga saya tertarik untuk melakukan pemesanan

#### Acceptance Criteria

1. WHEN pengunjung membuka website untuk pertama kali, THE Website SHALL menampilkan pop-up banner promosi
2. THE Pop-up Banner SHALL menampilkan informasi "Gratis Ongkir dengan Minimal 2 Pembelian"
3. THE Pop-up Banner SHALL menyediakan tombol untuk menutup pop-up
4. THE Website SHALL menampilkan pop-up hanya sekali per sesi browser

### Requirement 4

**User Story:** Sebagai pengunjung website, saya ingin dapat memesan makanan melalui tombol pesan, sehingga saya dapat melakukan transaksi dengan mudah

#### Acceptance Criteria

1. THE Website SHALL menampilkan tombol "Pesan" pada setiap item menu
2. WHEN pengunjung menekan tombol "Pesan", THE Website SHALL memulai proses pemesanan
3. THE Website SHALL menampilkan tombol "Pesan" yang mudah terlihat dan diakses

### Requirement 5

**User Story:** Sebagai pengunjung website, saya ingin dapat mengakses restoran melalui platform delivery, sehingga saya dapat memesan melalui aplikasi favorit saya

#### Acceptance Criteria

1. THE Website SHALL menampilkan iklan atau link untuk GoFood
2. THE Website SHALL menampilkan iklan atau link untuk GrabFood
3. THE Website SHALL menampilkan iklan atau link untuk ShopeeFood
4. WHEN pengunjung menekan link GoFood, THE Website SHALL mengarahkan ke aplikasi atau halaman GoFood
5. WHEN pengunjung menekan link GrabFood, THE Website SHALL mengarahkan ke aplikasi atau halaman GrabFood
6. WHEN pengunjung menekan link ShopeeFood, THE Website SHALL mengarahkan ke aplikasi atau halaman ShopeeFood

### Requirement 6

**User Story:** Sebagai pelanggan korporat atau event organizer, saya ingin dapat memesan dalam jumlah banyak atau catering, sehingga saya dapat memenuhi kebutuhan acara atau kantor saya

#### Acceptance Criteria

1. THE Website SHALL menyediakan fitur "Pesan Catering" atau "Pesan Porsi Banyak"
2. THE Website SHALL menampilkan formulir pemesanan catering
3. THE Catering Form SHALL meminta informasi jumlah porsi yang diinginkan
4. THE Catering Form SHALL meminta informasi tanggal dan waktu pengiriman
5. THE Catering Form SHALL meminta informasi kontak pelanggan
6. WHEN pelanggan mengisi formulir catering, THE Website SHALL menyimpan atau mengirimkan informasi pemesanan

### Requirement 7

**User Story:** Sebagai pengunjung website, saya ingin website yang responsif dan mudah digunakan, sehingga saya dapat mengakses dari berbagai perangkat

#### Acceptance Criteria

1. THE Website SHALL dapat diakses melalui desktop browser
2. THE Website SHALL dapat diakses melalui mobile browser
3. THE Website SHALL menampilkan layout yang responsif sesuai ukuran layar
4. THE Website SHALL memiliki navigasi yang intuitif dan mudah digunakan

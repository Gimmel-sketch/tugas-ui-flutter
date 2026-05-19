# Tugas UI/UX Flutter - WhatsApp

## Identitas
- **Nama:** Muhammad Fajar Aulia
- **NIM:** 2455201110010
- **Pilihan:** A - WhatsApp

## Deskripsi Singkat
Aplikasi ini membuat tampilan UI WhatsApp dengan dua halaman utama:

1. **Halaman Chat List**  
   Menampilkan daftar percakapan seperti WhatsApp, lengkap dengan nama kontak, pesan terakhir, waktu pesan, avatar, indikator pesan belum dibaca, tab navigasi, tombol pencarian, menu, dan floating action button.

2. **Halaman Percakapan**  
   Menampilkan ruang chat antara pengguna dan kontak yang dipilih. Halaman ini memiliki app bar berisi avatar dan nama kontak, daftar bubble chat, pembatas tanggal, kolom input pesan, tombol emoji, lampiran, kamera, mikrofon, serta tombol kirim saat teks diisi.

## Widget yang Digunakan
- **Scaffold** - membuat struktur utama halaman seperti app bar, body, dan floating action button.
- **AppBar** - menampilkan header aplikasi WhatsApp, judul halaman, ikon aksi, dan menu.
- **TabBar dan TabBarView** - membuat navigasi tab Camera, Chats, Status, dan Calls.
- **ListView.separated** - menampilkan daftar chat dengan pemisah antar item.
- **ChatListTile** - widget custom untuk menampilkan satu item percakapan pada halaman chat list.
- **CircleAvatar** - menampilkan avatar kontak atau grup.
- **Row dan Column** - menyusun elemen UI secara horizontal dan vertikal.
- **Text** - menampilkan nama kontak, pesan, waktu, dan label lainnya.
- **Icon dan IconButton** - menampilkan ikon pencarian, menu, panggilan, video call, lampiran, kamera, dan emoji.
- **FloatingActionButton** - menampilkan tombol untuk membuat chat baru.
- **Navigator dan MaterialPageRoute** - berpindah dari halaman chat list ke halaman percakapan.
- **Stack** - menyusun background chat dan daftar pesan pada halaman percakapan.
- **TextField** - membuat kolom input untuk mengetik pesan.
- **GestureDetector** - menangani aksi tekan pada tombol kirim atau mikrofon.
- **Container** - membuat layout, bubble chat, badge pesan, dan styling warna.
- **SafeArea** - menjaga input chat agar tidak tertutup area sistem perangkat.

## Screenshot
![Halaman Chat List](<screenshot/Screenshot 2026-05-19 212947.png>)

![Halaman Percakapan](<screenshot/Screenshot 2026-05-19 213010.png>)

## Wireframe
![Wireframe Chat List](<wireframe/Screenshot 2026-05-19 205432.png>)

![Wireframe Percakapan](<wireframe/Screenshot 2026-05-19 205719.png>)

## Kesulitan yang Ditemui
Kesulitan utama yang ditemui adalah saat membuat wireframe, karena perlu menentukan susunan elemen agar tampilan tetap mirip dengan WhatsApp dan mudah dipahami sebelum masuk ke proses implementasi. Kendala ini diatasi dengan membuat rancangan sederhana terlebih dahulu, lalu menyesuaikan posisi komponen utama seperti app bar, daftar chat, bubble pesan, dan kolom input agar sesuai dengan tampilan aplikasi yang dibuat.

# ResiScan

PWA pemindai label paket untuk membaca dan menyimpan:

- nomor resi;
- nama pembeli;
- nama barang;
- harga dan quantity;
- hari dan tanggal otomatis;
- marketplace;
- bunyi beep dan getaran ketika nomor resi berhasil terbaca;
- status sinkronisasi Google Sheets.

Data disimpan lebih dulu di perangkat sehingga aplikasi tetap bisa digunakan saat
offline. Saat koneksi kembali tersedia, data yang tertunda dapat disinkronkan.

## Menjalankan di komputer

Klik dua kali `jalankan-aplikasi.bat`. Browser akan membuka:

`http://localhost:5173`

Alternatif melalui terminal:

```bash
npm install
npm run dev
```

Build produksi sudah tersedia di folder `dist`. Untuk membuat ulang:

```bash
npm run build
```

## Memasang di HP

Kamera PWA di HP memerlukan alamat HTTPS. Deploy folder ini ke Netlify, Vercel,
Cloudflare Pages, atau hosting HTTPS lain. Konfigurasi Netlify sudah disertakan.

Cara paling mudah:

1. Masuk ke Netlify lalu buat site baru dari folder/repository ini.
2. Build command: `npm run build`.
3. Publish directory: `dist`.
4. Buka URL HTTPS hasil deployment di Chrome Android.
5. Tekan tombol **Pasang**, atau menu browser → **Tambahkan ke layar utama**.

## Menghubungkan Google Sheets

Google Sheets tidak mengizinkan situs menulis data hanya dengan link berbagi.
ResiScan menggunakan connector Apps Script agar izin tetap berada di akun Anda.

1. Buat Google Sheets kosong dan salin URL-nya.
2. Buka [Google Apps Script](https://script.google.com) dan buat project baru.
3. Salin isi `google-apps-script/Code.gs` ke editor.
4. Pilih **Deploy → New deployment → Web app**.
5. Pilih **Execute as: Me** dan **Who has access: Anyone**.
6. Izinkan akses, lalu salin URL Web App yang berakhiran `/exec`.
7. Di ResiScan buka **Pengaturan**, tempel kedua URL, lalu pilih **Uji koneksi**.

Tab `Data Resi` beserta judul dan format harga akan dibuat otomatis.

## Catatan pembacaan label

OCR hanya dapat membaca informasi yang benar-benar tercetak pada label. Beberapa
marketplace menyembunyikan harga atau nama barang; kolom tersebut dapat dilengkapi
melalui layar pemeriksaan sebelum data disimpan.

# Web Pelanggaran Siswa

Gratis sepenuhnya: tampilan di **GitHub Pages**, data dan login di **Supabase** (paket Free).

## Peran

| Peran | Bisa apa |
|---|---|
| Guru, OSIS | Login, input pelanggaran, lihat riwayat inputnya sendiri |
| BK | Lihat rekap semua data, unduh CSV |
| Admin | Semua fitur BK, plus ubah/hapus data pelanggaran dan atur pengguna |

## Langkah pemasangan

1. **Buat project Supabase.** Daftar di supabase.com, klik *New project* (paket Free), tunggu selesai.
2. **Buat tabel.** Buka *SQL Editor* > *New query*, tempel isi `setup.sql`, klik *Run*.
3. **Kunci pendaftaran.** *Authentication* > *Sign In / Providers* > matikan *Allow new users to sign up*. Dengan begitu hanya akun buatan admin yang bisa masuk.
4. **Buat akun.** *Authentication* > *Users* > *Add user* > *Create new user*. Isi email dan password, centang *Auto Confirm User*. Ulangi untuk setiap guru, OSIS, BK, dan admin. Semua akun baru otomatis berperan Guru.
   Jadikan akun Anda admin: di *SQL Editor* jalankan
   `update profiles set role='admin' where email='EMAIL_ANDA';`
   Peran lain (BK, OSIS) diatur dari tab **Pengguna** setelah Anda login sebagai admin.
5. **Isi kunci di `index.html`.** Klik tombol *Connect* di bagian atas project, atau buka *Project Settings* > *API Keys*. Salin **Project URL** dan **Publishable key** (berawalan `sb_publishable_`; jika project lama hanya punya kunci `anon`, kunci itu juga bisa dipakai). Tempel ke `SB_URL` dan `SB_KEY` di bagian atas script `index.html`. Publishable key aman berada di file publik karena data dijaga aturan akses (RLS) dari `setup.sql`. Jangan pernah memakai **Secret key** atau `service_role` di file ini.

## Upload ke GitHub

1. Buka github.com > *New repository* > beri nama (mis. `web-pelanggaran-siswa`) > *Create repository*.
2. Klik *uploading an existing file*, seret `index.html`, `setup.sql`, dan `README.md` > *Commit changes*.
3. *Settings* > *Pages* > *Branch*: `main`, folder `/ (root)` > *Save*.
4. Tunggu 1 sampai 2 menit. Alamat web: `https://USERNAME.github.io/web-pelanggaran-siswa/`

Kalau nanti mengubah `index.html`, upload ulang file itu ke repository dan commit; situs ikut diperbarui.

## Aturan status mingguan (tab Rekap)

- Lebih dari 2 pelanggaran dalam satu minggu: **Peringatan**
- Minggu berikutnya tidak melanggar: kembali **Aman** (tidak dipanggil). Melanggar lagi: **Pelanggaran ke-2**
- Minggu berikutnya tidak melanggar: **Aman**. Masih melanggar: **SP**

Minggu dihitung Senin sampai Minggu. Siswa dikenali dari nama dan kelas, jadi tulis nama secara konsisten.

## Catatan

- Paket Free Supabase menjeda project yang tidak dipakai 7 hari. Kalau terjadi, buka dashboard Supabase dan klik *Restore project*.
- Rekap menampilkan sampai 1.000 data terbaru.

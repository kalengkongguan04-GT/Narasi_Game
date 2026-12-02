# Jalur A (Emir): prompt tambahan

Jalankan A-1 SETELAH 4B selesai dan di-commit (boleh sebelum atau sesudah 4C).
Jalankan A-2 SETELAH 4C selesai, dan Nopal dan Romi sudah push (git pull dulu).
Prompt A-1 INI MENGGANTIKAN prompt variabel "puzzle_istri / puzzle_anak" yang pernah dikirim lewat chat.

## A-1: variabel baru, karakter, dan guard babak

```
Baca PETA_KEPEMILIKAN.md dan CATATAN_PROYEK.md. Kamu Jalur A.
Jalankan git pull. JANGAN git add, commit, atau push.

Wilayahmu: lihat PETA_KEPEMILIKAN.md bagian 2. Dilarang mengedit
file .tscn.

Kerjakan:
1. Daftarkan variabel Dialogic baru di project.godot, meniru 6
   variabel yang sudah ada: babak (angka, default 1),
   hasil_turning_point (teks, kosong), jawaban_istri (teks, kosong),
   jawaban_anak (teks, kosong), ending_akhir (teks, kosong).
2. Buat 2 karakter placeholder di dialog/karakter/, meniru MC.dch:
   DarkMC.dch (nama tampilan "Dark MC") dan Tamu.dch (nama tampilan
   "Tamu").
3. Pastikan Dialogic.VAR.reset() dan reset New Game ikut mereset
   variabel baru (babak kembali 1).
4. Guard babak: semua logika Act 1 (monolog bangun dan pilihan di
   kamar.gd, ketukan di Act1Progress, penanda ruangan, interaksi
   komputer/kalender/TV, DoorNavigator) hanya aktif kalau
   Dialogic.VAR babak == 1. Saat babak != 1: scene Kamar, Ruang
   Kerja, Ruang Tamu tampil sebagai latar saja. Player tidak bisa
   bergerak dan interaksi (E) nonaktif, karena jalannya cerita
   diatur Act2Manager atau Act3Manager. Ubah seminimal mungkin dan
   tunjukkan diff-nya.
5. Tunjukkan git diff project.godot.

Uji lewat runtime: game Act 1 (babak = 1) tetap berjalan persis
seperti sebelumnya, termasuk Tidur dan ending rahasia. Laporan
maksimal 10 baris. Berhenti dan tunggu.
```

## A-2: integrasi Act 1 > Act 2 > Act 3

```
Baca PETA_KEPEMILIKAN.md dan CATATAN_PROYEK.md. Kamu Jalur A.
Jalankan git pull. JANGAN git add, commit, atau push.

Syarat: A-1 dan 4C selesai, script/act2/act2_manager.gd dan
script/act3/act3_manager.gd sudah diisi (bukan stub lagi). Kalau
masih stub, berhenti dan lapor.

Kerjakan:
1. Di akhir Loop 4 (setelah dialog_bertiga loop 4 selesai), GANTI
   layar "Akhir Act 1 / Bersambung / kembali ke menu" dengan: fade
   hitam lalu panggil Act2Manager.mulai(). Jangan menghapus logika
   reset; pindahkan ke akhir Act 3 jika perlu (Act3Manager
   mengembalikan ke menu).
2. Kalau scene/audio/audio_manager.tscn sudah ada, daftarkan sebagai
   Autoload bernama AudioManager, di bawah Dialogic di daftar
   Autoload. Kalau tidak ada, lewati.
3. Tunjukkan git diff project.godot.

Uji lewat runtime, jalur lengkap dari New Game: Act 1 sampai Loop 4 >
Act 2 > Act 3 > tiap ending (ending1, ending2, ending3) > kembali ke
menu > New Game lagi tanpa sisa status. Laporkan tiap ending yang
sudah dicoba dan error kalau ada. Laporan maksimal 12 baris. Berhenti
dan tunggu.
```

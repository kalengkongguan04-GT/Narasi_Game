# Catatan Proyek: Narasi_Game

> File ini adalah "buku serah terima" untuk semua AI dan anggota tim.
> **Baca file ini dulu sebelum mengerjakan apa pun. Perbarui bagian Progres dan Catatan Terakhir setelah selesai.**
> Sumber cerita lengkap: dokumen "Timeline dan Dialog" (Act 1 sudah lengkap, Act 2 dan 3 masih draf dan belum final).

## Info teknis
- Engine: Godot 4.7.2 stable
- Plugin dialog: Dialogic 2.0-Alpha-20 (versi alpha, nama signal atau fungsi bisa beda dari dokumentasi)
- Lokasi project: `D:\Asset\Narasi_Game` (repo GitHub)
- Ada project Godot kedua di `new-game-project/` (kemungkinan percobaan, belum dipastikan perlu dikeluarkan dari repo)
- MCP Godot terpasang di Claude dan Antigravity. `GODOT_PATH` harus mengarah ke file `.exe` Godot, **bukan** ke folder project.
- **Interaksi pintu = pilihan.** Setiap pintu memunculkan 2 opsi, dan memilih salah
  satu langsung memindahkan ke scene tujuan. Dibuat dengan event Choice di Dialogic
  yang mengirim Signal, lalu satu script kecil memindahkan scene.
  - Tiap ruangan punya satu pintu dengan 2 opsi (dua ruangan lain). Memilih opsi langsung pindah scene.
- Semua loop memakai struktur scene yang sama, hanya isi dialog yang berganti menurut `loop`.

## Gambaran besar cerita
MC koma di rumah sakit. Semua yang dialami pemain terjadi di dalam kepalanya. Tanggal perulangan: **12 Desember 2012** (hari pembagian rapor anak).
- **Act 1:** MC terjebak dalam 4 loop hari yang sama di rumahnya. (Lengkap)
- **Act 2:** MC menjadi hantu yang mengamati dampak tindakan masa lalunya (Ibu, MC, Anak), berakhir di turning point bersama Dark MC. (Draf)
- **Act 3:** Ruang putih, puzzle penghakiman, tiga ending (1: pengakuan penuh dan sadar, 2: pasrah dan meninggal, 3: pengakuan sebagian dan sadar dengan rasa mengganjal). (Draf)

## ACT 1 (fokus saat ini)

Lokasi hanya 3 ruangan: **Kamar, Ruang Kerja, Ruang Tamu**. Tanpa lorong dan tanpa animasi sprite rumit. Momen visual berat dialihkan ke cutscene atau teks.

### Alur
- **Pembuka:** Cutscene 1 (siluet), lalu Kamar. MC merasa tidak asing dengan kamarnya.
- **Loop 1 (mimpi indah):** Pilihan Tidur atau Mencari Tau. Ruang Kerja (tanggal 12 Desember 2012, baru di-PHK) dan Ruang Tamu (berita TV kecelakaan mobil, siluet), **keduanya wajib dikunjungi, urutan bebas**. Ketukan pintu, Cutscene 2 (bertemu istri dan anak), Dialog 1 (bertiga), Dialog 2 (monolog kamar, mengira mimpi indah), Cutscene 3 (siluet kenyataan).
- **Loop 2 (bingung):** Dialog 3 (bangun, bingung). Pilihan Tidur atau Mencari Tau. Alur ruangan sama dengan Loop 1, **tanpa** cutscene pertemuan, diganti monolog kebingungan lalu dialog bertiga (Dialog 4). Dialog 5 (monolog kamar), tidur, masuk Loop 3.
- **Loop 3 (melawan perulangan):** Setelah istri dan anak pulang, ada pembicaraan. Dalam pembicaraan itu MC bertanya ke istri soal kejanggalan, dan jawaban itulah yang **mengarahkan MC menyelidiki Ruang Kerja** (Dialog 6 dan 7: internet rusak). Dialog 8: MC kembali ke kamar dan menunggu malam, mencoba tidak tidur. Istri masuk kamar lalu tidur, MC berdiri terjaga. Cutscene 4 (perulangan banyak, **glitch besar**), masuk Loop 4.
- **Loop 4 (frustrasi):** Dialog/Aksi 9: MC mencoba kabur dari rumah. **Saat membuka pintu, MC langsung muncul di kamar lagi dan loop mengulang.** Dialog 10: ingatan lama kembali, MC marah-marah ke istri dan anak, **tanpa pilihan**. Cutscene 5, transisi ke Act 2.

### Keputusan yang sudah final (Act 1)
- **Ending rahasia Tidur:** kalau pemain memilih Tidur sebanyak 3 kali, MC terjebak selamanya di dunia itu, dan di dunia nyata dia meninggal.
- **Berita TV kecelakaan:** hanya **siluet biasa tanpa penjelasan siapa korbannya**. Jangan sebut nama atau identitas.
- **Nama karakter:** ditulis terakhir. Sementara pakai placeholder: `MC`, `Istri`, `Anak`. Di Dialogic, nama tampilan karakter terpisah dari ID-nya, jadi nama final cukup diganti di satu tempat.
- **Cutscene:** belum diputuskan bentuk akhirnya (kemungkinan karakter dianimasikan). Tulis sebagai **timeline terpisah** supaya mudah diganti. Isi sementara: layar dan teks.
- **Glitch:** menggambarkan **kondisi mental atau emosi MC** dan berfungsi sebagai twist game. Pemakaian bisa lebih luas dari Cutscene 4, ditentukan saat Act 1 selesai.

## Hal yang masih perlu dikonfirmasi (jangan menebak)
- **Mekanik Tidur:** setelah memilih Tidur, apakah MC bangun lagi di pagi yang sama dan pilihan muncul kembali? Apakah hitungan 3 kali dijumlahkan lintas Loop 1 dan 2? (Dokumen menulis "berturut-turut" di Loop 1 dan "akumulasi" di Loop 2.)
- **Loop 3:** apakah ada eksplorasi ruangan sebelum ketukan pintu, atau langsung ketukan lalu dialog bertiga, baru MC diarahkan ke Ruang Kerja? Pilihan Tidur tidak ada di Loop 3 dan 4 (sesuai dokumen).
- **Loop 4:** apakah membuka pintu itu aksi pemain (klik pintu depan di Ruang Tamu)? Setelah kembali ke kamar, apakah langsung ke dialog bertiga?
- Urutan waktu kejadian asli antara adegan kantor, PHK, ledakan emosi, dan kepergian istri (berkaitan dengan Act 2).

## Variabel Dialogic (rencana)
| Variabel | Fungsi |
|---|---|
| `loop` | Loop ke berapa (1 sampai 4) |
| `tidur_count` | Hitungan pilihan Tidur (ending rahasia di 3) |
| `sudah_ruang_kerja` | Sudah ke Ruang Kerja atau belum |
| `sudah_ruang_tamu` | Sudah ke Ruang Tamu atau belum |

Rencana untuk Act 2 dan 3 (belum final): hasil turning point (dihakimi atau pasrah) dan hasil puzzle (pengakuan penuh atau sebagian).

## Struktur timeline (rencana)
Satu timeline per lokasi, isinya berubah menurut `loop`:
`cutscene_1` sampai `cutscene_5` (terpisah), `kamar_pilihan`, `ruang_kerja`, `ruang_tamu`, `dialog_bertiga`, `monolog_kamar`, `ending_tidur`.

## Sistem glitch (sudah dibuat)
File:
- `res://shader/glitch.gdshader`
- `res://script/glitch_layer.gd` (Autoload `Glitch`, CanvasLayer layer 100)
- `res://scene/efek/glitch_layer.tscn`
- `res://script/glitch_pojok_zona.gd` dan `res://scene/efek/glitch_pojok.tscn` (penanda glitch pojok per scene)

Cara pakai:
```gdscript
Glitch.play("kecil")          # glitch tengah, preset: kecil, sedang, besar
Glitch.play_custom(2.0, 0.8)  # durasi detik, kekuatan 0..1
Glitch.set_corner(0.8)        # glitch pojok manual
Glitch.set_corner(0.0)        # matikan glitch pojok
```
Dari Dialogic (event Signal): `glitch_kecil`, `glitch_sedang`, `glitch_besar`, `pojok_on`, `pojok_off`.

Glitch pojok **mati default**. Nyalakan per scene dengan men-drag `glitch_pojok.tscn` ke scene itu (atur `kekuatan` di Inspector).

Catatan:
- Autoload `Dialogic` harus berada **di atas** `Glitch` di daftar Autoload.
- Glitch ikut mengenai kotak dialog karena satu lapisan layar penuh. Kalau mau dialog bersih, turunkan layer `Glitch` di bawah layer Dialogic.

## Progres
- [x] Koneksi Godot MCP (Claude dan Antigravity)
- [x] Glitch tengah, sudah dites dan tampilannya bagus
- [x] Glitch pojok menetap, kode dibuat dan efek terlihat di menu
- [x] Glitch pojok per scene (`glitch_pojok.tscn`), kode dibuat
- [ ] Tes glitch pojok per scene (menu bersih, scene bernode menyala, pindah scene)
- [ ] Jawab pertanyaan yang masih terbuka di atas
- [ ] Buat karakter (`.dch`) di editor Dialogic: `MC`, `Istri`, `Anak`
- [ ] Scene Kamar, Ruang Kerja, Ruang Tamu
- [ ] Timeline Loop 1
- [ ] Timeline Loop 2, 3, 4
- [ ] Cutscene 1 sampai 5 (placeholder)
- [ ] Ending rahasia Tidur

## Aturan untuk AI yang mengerjakan project ini
1. **Commit sebelum tugas besar.** Jangan mulai kalau ada perubahan yang belum di-commit tanpa bertanya.
2. Satu tugas = satu hal selesai utuh. Laporkan hasil, lalu tunggu persetujuan sebelum lanjut.
3. **Jangan mengubah, menimpa, menghapus, atau memindahkan file di luar yang diminta.** Kalau nama file sudah ada, berhenti dan tanya.
4. Pakai sintaks **Godot 4** (`@onready`, `await`), bukan Godot 3.
5. Scene `.tscn` sebaiknya dibuat lewat tool Godot, bukan ditulis manual sebagai teks, supaya formatnya tidak rusak.
6. Kalau ada error, laporkan pesan error persisnya. Jangan memperbaikinya dengan mengubah file lain tanpa bertanya.
7. Jangan menebak keputusan cerita. Kalau ada di daftar "masih perlu dikonfirmasi", tanyakan ke pemilik project.
8. Setelah selesai, perbarui bagian **Progres** dan **Catatan Terakhir** di file ini.

## Catatan terakhir
- Act 1 sudah dipahami dari dokumen timeline. Sebagian pertanyaan sudah dijawab (ending rahasia Tidur, Loop 3 dan 4, siluet kecelakaan, nama, cutscene, glitch).
- Langkah berikutnya: konfirmasi mekanik Tidur dan Loop 3, buat karakter placeholder, lalu tulis timeline Loop 1.
- `git push` belum dilakukan (branch lokal lebih maju dari origin).
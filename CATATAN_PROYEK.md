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
- [x] Buat karakter (`.dch`) placeholder di `dialog/karakter/`: `MC`, `Istri`, `Anak`, `DarkMC`, `Tamu`
- [x] Daftarkan variabel Dialogic di `project.godot` (6 variabel Act 1 + 5 variabel A-1: `babak`, `hasil_turning_point`, `jawaban_istri`, `jawaban_anak`, `ending_akhir`) + guard `babak == 1`
- [x] Sistem pintu langsung via Choice Dialogic + Signal (`DoorNavigator`, tanpa lewat `Room_2.tscn`)
- [x] Scene Kamar, Ruang Kerja, Ruang Tamu (`kamar.tscn`, `ruang_kerja.tscn`, `scene/act1/ruang_tamu.tscn` + `kasur`, `lemari`, `jam_dinding`, `PintuKeluar`, & `NPCs/*` sudah terhubung)
- [x] Revisi lengkap Timeline Act 1 (`dialog/act1/A1_*.dtl` terstandarisasi Loop 1–4, auto-trigger `ML1–ML3`, objek `[ONCE-GLOBAL]` / `[ONCE/MATI]`, `A1_ending_tidur`, serta `AudioManager` Autoload)
- [x] Integrasi A-2 (`act1_progress.gd`: akhir `A1_20_C5_transisi_act2.dtl` memanggil `Act2Manager.mulai()`, tanpa reset di akhir Loop 4; reset dilakukan oleh `Act3Manager.mulai()`)
- [x] Cutscene 1 sampai 5 placeholder (`A1_1_C1`, `A1_6_C2`, `A1_9_C3`, `A1_17_C4`, `A1_20_C5`)
- [x] Ending rahasia Tidur (`A1_3_kasur_loop1.dtl` / `A1_11_kasur_loop2.dtl` + `A1_ending_tidur.dtl` + `kamar.gd`)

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
- **Ringkasan serah terima (sesi Antigravity):**
  1. **File yang dibuat/diubah (status `git status` sebelum edit catatan ini: `working tree clean`, sinkron dengan `origin/main`):**
     - Dibuat: `shader/glitch.gdshader`, `script/glitch_layer.gd`, `scene/efek/glitch_layer.tscn`, `script/glitch_pojok_zona.gd`, `scene/efek/glitch_pojok.tscn`, `test_glitch.gd`, `test_glitch.tscn`, `dialog/karakter/{MC,Istri,Anak}.dch`, `dialog/act1/{pintu_kamar,pintu_ruang_kerja,pintu_ruang_tamu,kamar_pilihan,ending_tidur}.dtl`, `script/act1/{door_navigator.gd,ruang_tamu.gd,test_pintu.gd}`, `scene/act1/{ruang_tamu.tscn,test_pintu.tscn}`.
     - Diubah: `project.godot` (Autoload `Glitch`, 6 variabel Dialogic, direktori `.dch`/`.dtl`), `script/pintu.gd`, `script/ruang_kerja.gd`, `script/kamar.gd`. Tidak ada file yang dihapus.
  2. **Interaksi pintu (tanpa `Room_2.tscn`):**
     - Ditangani oleh `script/act1/door_navigator.gd` (`DoorNavigator`) bersama `script/pintu.gd` (Kamar → `pintu_kamar.dtl`), `script/ruang_kerja.gd` (`pintu_ruang_kerja.dtl`), dan `script/act1/ruang_tamu.gd` (`pintu_ruang_tamu.dtl`).
     - Alur: tekan `E` di pintu → tampil Choice Dialogic 2 opsi → kirim `[signal arg="pergi_*"]` → `DoorNavigator.handle_signal()` memanggil `AnimasiUi.ganti_scene(scene, marker)` langsung ke scene tujuan.
     - `pintu.gd` masih dipakai sebagai script pintu di `kamar.tscn` (sudah diperbarui ke Dialogic Choice); `Room_2.tscn` & `room_2.gd` tidak lagi dipakai sebagai penghubung (masih tersimpan di repo).
  3. **Pilihan Tidur / Mencari Tahu (`kamar_pilihan.dtl`, `ending_tidur.dtl`, `kamar.gd`):**
     - Variabel `{tidur_count}` bertambah `+= 1` setiap memilih `Tidur lagi`.
     - Tidur ke-1 (`0→1`) & ke-2 (`1→2`): monolog singkat → `[signal arg="tidur_ulang"]` → layar fade hitam via `AnimasiUi.ganti_scene("res://scene/kamar.tscn")` → `kamar.gd` menunggu transisi & layout Dialogic idle (`_wait_dialogic_idle()`) lalu membuka `kamar_pilihan.dtl` dengan monolog bangun ulang dan 2 pilihan lagi.
     - Tidur ke-3 (`2→3`): kirim `[signal arg="mulai_ending_tidur"]` → jalankan `ending_tidur.dtl` (layar fade hitam `[background arg="#000000ff" fade="1.5" wait="true"]`, narasi rumah sakit, judul ending) → `[signal arg="ending_tidur_selesai"]` mereset `Dialogic.VAR.reset()` dan kembali ke `mainmenu.tscn`.
  4. **Status pengujian:**
     - Sudah dites (0 error runtime): glitch tengah (`test_glitch.tscn`), menu utama bebas glitch pojok, `test_pintu.tscn`, navigasi pintu langsung `Kamar → Ruang Kerja → Ruang Tamu → Kamar`, dan siklus penuh Tidur ke-1 → ke-2 → ke-3 → Ending Rahasia → reset variabel → Main Menu.
     - Belum dites: `glitch_pojok.tscn` di dalam scene game + pindah scene, pilihan `Mencari tahu` secara penuh, alur mulai dari `mainmenu.tscn` (New Game/Load), signal glitch dari `.dtl`, serta interaksi objek lama (`jendela`, `cermin`, `foto_keluarga`, `kalender`).
  5. **Belum selesai / catatan teknis:**
     - Belum ada: aset gambar final Komputer & TV (saat ini memakai placeholder `ColorRect`), pemicu & cutscene ketukan pintu (`cek_ketukan()` baru berupa stub `print` status di `script/act1/act1_progress.gd`), `cutscene_1`–`5`, `dialog_bertiga`, `monolog_kamar`, dan Loop 2–4.
     - Teknis: `SaveManager`/`Mainmenu.gd` belum menyimpan atau me-reset `Dialogic.VAR`, player belum dikunci saat dialog aktif, masih ada 3 warning `UNUSED_PARAMETER` (`delta`) di `foto_keluarga.gd`/`jendela.gd`/`cermin.gd`, dan file tes (`test_glitch.*`, `test_pintu.*`) masih ada di repo.
- **Progres Tahap 3 (Interaksi Ruang Kerja & Ruang Tamu — selesai & dites):**
  - Timeline baru di `dialog/act1/`: `ruang_kerja_masuk.dtl`, `komputer.dtl`, `kalender.dtl`, `ruang_tamu_masuk.dtl`, `tv.dtl` (Dialogic editor otomatis mendaftarkannya ke `directories/dtl_directory` di `project.godot`). `res://dialog/kalender.dtl` lama dibiarkan utuh tanpa diubah.
  - `script/act1/act1_progress.gd` (`Act1Progress`): menyediakan `is_dialogic_idle()` (menunggu transisi/layout Dialogic sebelum monolog masuk diputar) dan stub `cek_ketukan()` yang mencetak `cek_ketukan | sudah_ruang_kerja=<bool> | sudah_ruang_tamu=<bool>`.
  - **Ruang Kerja** (`scene/ruang_kerja.tscn`, `script/ruang_kerja.gd`):
    - Monolog masuk `ruang_kerja_masuk.dtl` hanya diputar jika `komputer_dibaca == false` dan `kalender_dilihat == false`.
    - Objek baru `komputer` (placeholder `ColorRect` + `Area2D` + `[E]`) menjalankan `komputer.dtl` (`[signal arg="glitch_kecil"]`, set `komputer_dibaca = true`).
    - Objek lama `kalender` (sebelumnya memanggil `res://dialog/kalender.dtl` tanpa mengubah variabel) kini menjalankan `res://dialog/act1/kalender.dtl` (set `kalender_dilihat = true`).
    - `sudah_ruang_kerja` hanya berubah menjadi `true` setelah **keduanya** (`komputer_dibaca` dan `kalender_dilihat`) `true`, memanggil `cek_ketukan()`, lalu memunculkan pengingat ke Ruang Tamu jika `sudah_ruang_tamu == false`.
  - **Ruang Tamu** (`scene/act1/ruang_tamu.tscn`, `script/act1/ruang_tamu.gd`):
    - Monolog masuk `ruang_tamu_masuk.dtl` (`"TV menyala."`) hanya diputar jika `sudah_ruang_tamu == false`.
    - Objek baru `tv` (placeholder 2 `ColorRect` + `Area2D` + `[E]`) menjalankan `tv.dtl` (Reporter sebagai teks narasi `Reporter\: ...`, placeholder teks siluet kecelakaan, `[signal arg="glitch_kecil"]`, set `sudah_ruang_tamu = true`), memanggil `cek_ketukan()`, lalu memunculkan pengingat ke Ruang Kerja jika `sudah_ruang_kerja == false`.
  - **Hasil uji runtime (0 error game):**
    - Urutan normal (`Kamar → Ruang Kerja [Komputer → Kalender] → Ruang Tamu [TV]`): monolog masuk muncul 1x, `sudah_ruang_kerja` baru `true` setelah kedua objek selesai dibaca, `cek_ketukan()` mencetak `sudah_ruang_kerja=true | sudah_ruang_tamu=false` lalu `true | true`, pengingat muncul hanya saat ruangan sebelah belum selesai, dan masuk ulang Ruang Kerja tidak memutar monolog masuk lagi.
    - Urutan terbalik (`Kamar → Ruang Tamu [TV] → Ruang Kerja [Kalender → Komputer] → Ruang Tamu`): pengingat ke Ruang Kerja muncul setelah TV, `cek_ketukan()` mencetak `false | true` lalu `true | true` setelah Komputer dibaca, dan masuk ulang Ruang Tamu tidak memutar monolog masuk lagi.
- **Progres Tahap 4A (Ketukan pintu & Dialog bertiga Loop 1 — selesai & dites):**
  - Timeline baru: `dialog/act1/dialog_bertiga.dtl` (kondisi `{loop} == 1`, karakter `MC`/`Istri`/`Anak`, ketukan + rapor placeholder + `[signal arg="glitch_kecil"]`).
  - `script/act1/act1_progress.gd`: `cek_ketukan()` menunggu Dialogic idle, memastikan `ketukan_sudah_terjadi` hanya berjalan sekali per loop ketika `sudah_ruang_kerja && sudah_ruang_tamu`, memindahkan player ke `ruang_tamu.tscn` lewat `AnimasiUi.ganti_scene` jika belum di Ruang Tamu, lalu memutar `dialog_bertiga.dtl` dan mencetak `"4A selesai, lanjut ke 4B"` setelah selesai. Ditambah `is_busy()` untuk mengunci gerak & interaksi selama Dialogic/ketukan aktif.
  - `script/act1/door_navigator.gd` & `script/player.gd`: `DoorNavigator.is_busy()` mendelegasikan ke `Act1Progress.is_busy()`, dan `player.gd` mengunci gerak saat `dialog_lock_move and Act1Progress.is_busy()`.
  - **Hasil uji runtime (0 error game):** Kedua urutan (`Kamar → Ruang Kerja → Ruang Tamu` & `Kamar → Ruang Tamu → Ruang Kerja`) lulus — ketukan hanya aktif setelah interaksi ruangan ke-2 ditutup dan hanya 1x (diuji ulang TV setelahnya tidak memicu lagi), transisi otomatis ke Ruang Tamu berjalan mulus tanpa memutar ulang `ruang_tamu_masuk.dtl`, player terkunci penuh saat dialog & bergerak lagi setelah selesai.
- **Progres Tahap 4B (Mekanisme pindah loop — selesai & dites):**
  - Timeline baru di `dialog/act1/`: `transisi_loop.dtl` (fade hitam saja), `monolog_kamar.dtl` (cabang `{loop}` 1 & 2, tanpa menambah `tidur_count`), `bangun_loop2.dtl` (bangun Loop 2 lalu `jump kamar_pilihan/pilihan`).
  - Timeline diubah: `dialog/act1/dialog_bertiga.dtl` (penambahan baris `MC: Iya. Aku ke kamar dulu.` di akhir `{loop} == 1`), `dialog/act1/kamar_pilihan.dtl` (label `pilihan` dan kondisi `[if {loop} <= 2]` pada opsi `Tidur lagi`).
  - Script diubah: `script/act1/act1_progress.gd` (`mulai_loop_berikutnya()`, `reset_progress()`, transisi setelah `dialog_bertiga` di loop 1 & 2 ke `kamar.tscn` + `monolog_kamar.dtl`), `script/kamar.gd` (membedakan awal loop vs reload tidur-ulang + `ending_tidur_selesai` memanggil `Act1Progress.reset_progress()`), `script/mainmenu.gd` (`_start_new_game()` memanggil `Act1Progress.reset_progress()`).
  - **Hasil uji runtime (2 putaran penuh tanpa menutup game, 0 error game):** Putaran 1 (`New Game → Kamar → Mencari tahu → Ruang Kerja → Ruang Tamu → ketukan → dialog_bertiga → monolog_kamar → transisi_loop → Loop 2 di Kamar [loop=2, penanda false, tidur_count=0] → pilihan muncul → Tidur 1–3 → Ending Rahasia → Main Menu`), lalu Putaran 2 (`New Game → Tidur 1 [tidur_count=1] → Mencari tahu → Ruang Tamu → Ruang Kerja → ketukan → dialog_bertiga → monolog_kamar → transisi_loop → Loop 2 di Kamar [loop=2, penanda false, tidur_count=1] → pilihan muncul → Tidur 2–3 → Ending Rahasia → Main Menu`).
- **Progres A-1 (Variabel baru, karakter, & guard `babak` — selesai & dites):**
  - Karakter placeholder baru: `dialog/karakter/DarkMC.dch` (`"Dark MC"`) dan `dialog/karakter/Tamu.dch` (`"Tamu"`), didaftarkan ke `project.godot`.
  - Variabel baru di `project.godot` (`dialogic/variables`): `babak=1.0`, `hasil_turning_point=""`, `jawaban_istri=""`, `jawaban_anak=""`, `ending_akhir=""` (direset juga oleh `Dialogic.VAR.reset()` & `Act1Progress.reset_progress()`).
  - Guard `Act1Progress.is_act1()` (`babak == 1`) dipasang di `act1_progress.gd`, `door_navigator.gd`, `kamar.gd`, `ruang_kerja.gd`, `ruang_tamu.gd`, `pintu.gd`, `player.gd`, `foto_keluarga.gd`, `jendela.gd`, dan `cermin.gd`.
  - **Uji runtime (0 error game):** New Game → Kamar → Tidur 1–3 → Ending Rahasia → Main Menu berjalan normal dengan seluruh 11 variabel ter-reset.
- **Progres Tahap 4C (Konten Loop 2, 3, 4 — selesai & dites):**
  - Timeline baru di `dialog/act1/`: `bangun_loop3.dtl`, `bangun_loop4.dtl`, `kabur.dtl`, `akhir_act1.dtl`.
  - Timeline diubah: `dialog/act1/dialog_bertiga.dtl` (cabang `{loop} == 2`, `3`, `4`), `dialog/act1/komputer.dtl` (cabang `{loop} == 3` + `[signal arg="komputer_loop3_selesai"]`, isi Loop 1–2 utuh), `dialog/act1/monolog_kamar.dtl` (cabang `{loop} == 3` + `[signal arg="glitch_besar"]`).
  - Script diubah: `script/act1/act1_progress.gd` (`mulai_loop3_kamar`, `jalankan_monolog_kamar_loop3`, `jalankan_kabur_loop4`, `AKHIR_ACT1_TIMELINE`), `script/kamar.gd`, `script/pintu.gd`, `script/ruang_kerja.gd`, `script/act1/ruang_tamu.gd`.
  - **Uji runtime (0 error game):** Alur penuh `Mainmenu → New Game → Loop 1 → Loop 2 → Loop 3 → Loop 4 (kabur → reload kamar tanpa naik loop → dialog_bertiga Loop 4 → Akhir Act 1 / Bersambung... → reset ke Mainmenu)` lulus (`loop=1,2,3,4` terverifikasi, tanpa pilihan Tidur di Loop 3–4, gerak terkunci saat dialog, tanpa penanda sisa antar loop); main ke-2 dari menu + siklus Tidur 1–3 & Ending Rahasia Tidur lulus.
- **Progres A-2 (Integrasi Act 1 > Act 2 > Act 3 — selesai):**
  - `script/act1/act1_progress.gd`: akhir Loop 4 setelah `dialog_bertiga.dtl` kini memutar fade hitam `TRANSISI_LOOP_TIMELINE` lalu memanggil `Act2Manager.mulai()` (menggantikan `AKHIR_ACT1_TIMELINE`, tanpa reset di akhir Loop 4; reset `Dialogic.VAR` + `Act1Progress` tetap dijalankan oleh `Act3Manager.mulai()` sebelum kembali ke `mainmenu.tscn`).
  - `project.godot`: tidak diubah (`scene/audio/audio_manager.tscn` belum ada, registrasi `AudioManager` dilewati).
  - **Uji runtime (0 error parse/game):** alur penuh `Mainmenu → New Game → Act 1 (Loop 1–4) → Act 2 (Turning Point: hakim) → Act 3 (jujur/jujur → ending1) → Mainmenu → New Game` terverifikasi mulus (seluruh variabel ter-reset saat kembali ke menu & New Game), plus cek singkat boot ke `mainmenu.tscn` bersih; cabang `ending2` (`pasrah`) dan `ending3` (`membela`) siap di-playtest manual oleh pemilik proyek.
- **Penyesuaian tata letak `scene/kamar.tscn` & `scene/act1/ruang_tamu.tscn` (2026-12-03, atas instruksi PM setelah pull pengecilan ruangan `x = 640..1280`):**
  - `scene/kamar.tscn`: `pintu` & `pintu_dalam_ruang_kamar_marker` dipindah ke paling kiri (`x = 700`), lalu objek interaktif digeser ke kanan mendekati `kasur` (`x = 1195`) dan `player` spawn (`x = 1155`): `jendela` (`x = 835`), `foto_keluarga` (`x = 965`), `cermin` (`x = 1100`, tepat di sebelah `kasur` sehingga `[E]` langsung aktif saat spawn), tanpa overlap antar-`Area2D`.
  - `scene/act1/ruang_tamu.tscn`: `tv` digeser ke tengah ruangan (`x = 960`), ditambah node pintu depan `PintuKeluar` di pojok kanan (`x = 1215, y = 708`, berisi `Sprite2D` `Pintu.PNG`, `PintuKeluarMarker` di `(0, 17)`, `Area2D` `68×128`, dan `Label` `[E]` tersembunyi), serta sinyal `body_entered`/`body_exited` `PintuKeluar/Area2D` dihubungkan ke root `ruang_tamu`.
  - Pemicu **kabur Loop 4** dipindahkan dari `script/pintu.gd` (kamar kini memakai `DoorNavigator.start_door_dialog(PINTU_TIMELINE)` di semua loop) ke `script/act1/ruang_tamu.gd` (`PintuKeluar`, hanya aktif ketika `Act1Progress.is_act1()`, `loop == 4`, dan `not Act1Progress.ketukan_sudah_terjadi`, memanggil `Act1Progress.jalankan_kabur_loop4(KABUR_TIMELINE)`), sehingga pemain harus berjalan dari kamar ke ruang tamu untuk keluar di Loop 4.
  - Diuji runtime: `kamar.tscn` (`cermin` `[E]` langsung menyala di spawn `x=1155`, jalan ke kiri → `pintu` `x=700` → ke `ruang_kerja` → kembali ke `kamar` spawn tepat di marker `x=700`), `ruang_tamu.tscn` (`tv` `[E]` di `x=960` aktif, Loop 1 di `PintuKeluar` `x=1215` tidak memunculkan `[E]` dan `E` tidak memicu kabur, 0 error parse/game); alur kabur Loop 4 (`PintuKeluar` → `kabur.dtl` → reload kamar → `dialog_bertiga.dtl`) terverifikasi di kode dan siap di-playtest manual oleh PM.
  - **Pengecekan bug pemicu ketukan setelah TV (2026-12-03):**
    - Diuji runtime `Main Menu → New Game → Kamar → Ruang Kerja (Komputer + Kalender) → Ruang Tamu → TV`: `cek_ketukan()` berjalan normal (`sudah_ruang_kerja=true | sudah_ruang_tamu=true`) dan `dialog_bertiga.dtl` (`(Tok tok tok.)`) langsung aktif dengan 0 error.
    - Penyebab paling mungkin bila terasa terlewat: pemain hanya memeriksa salah satu dari 2 objek di Ruang Kerja (`komputer` tanpa `kalender` atau sebaliknya) sehingga `sudah_ruang_kerja` masih `false`, sementara belum ada SFX audio ketukan (jalur C belum menambah `AudioManager`/aset audio).
    - Ditambahkan pengingat spesifik pada `dialog/act1/komputer.dtl`, `dialog/act1/kalender.dtl`, dan `dialog/act1/tv.dtl` bila salah satu objek Ruang Kerja belum diperiksa, dan sudah diuji runtime alur `Komputer → TV (pengingat kalender) → kembali ke Ruang Kerja → Kalender → otomatis pindah ke Ruang Tamu & memutar dialog_bertiga.dtl` (0 error game).
- Langkah berikutnya: playtest manual alur revisi Act 1 (Loop 1–4) dan commit perubahan bila sudah sesuai.
- **Revisi Lengkap Act 1 (penamaan `A1_*`, AudioManager, NPC statis, & penanda `[ONCE]` — 2026-12-03):**
  - `project.godot`: mendaftarkan Autoload `AudioManager` (`*res://scene/audio/audio_manager.tscn`, di bawah `Dialogic`) dan memperbarui `[dialogic] directories/dtl_directory` untuk seluruh timeline `A1_*`.
  - `dialog/act1/`: membuat 36 timeline terstruktur sesuai draf resmi (`A1_1_C1_cutscene_pembuka.dtl` s.d. `A1_20_C5_transisi_act2.dtl`, `A1_ML1_RK`/`A1_ML1_RT`/`A1_ML2_RT`/`A1_ML2_RK`/`A1_ML3_RT`, `A1_ending_tidur`, `A1_obj_*`, `A1_sys_*`), memakai karakter `Risa` & `Ridi` serta sinyal audio/glitch Jalur C; 9 file `.dtl` lama masih tertinggal di folder karena `Access is denied` di Windows namun sudah dilepas dari `project.godot`.
  - Script (`act1_progress.gd`, `kamar.gd`, `pintu.gd`, `ruang_kerja.gd`, `ruang_tamu.gd`, `cermin.gd`, `foto_keluarga.gd`, `jendela.gd`, `test_pintu.gd`): status `[ONCE - GLOBAL]` & `[ONCE / MATI]` disimpan statis di `Act1Progress`, objek `[ONCE - GLOBAL]` menampilkan `"..."` (`A1_obj_ulang.dtl`) pada interaksi ke-2+, `kasur`/`lemari`/`jam_dinding`/`PintuKeluar` terhubung, NPC statis `Risa`/`Ridi` tampil saat dialog bertiga/malam dan disembunyikan sesudahnya, pemicu ketukan Loop 1–2 menunggu `komputer_dibaca && sudah_ruang_tamu` (`ML1_RT`/`ML2_RT`), Loop 4 `PintuKeluar` masuk ke `A1_18` -> `A1_19` -> `A1_20_C5` -> `Act2Manager.mulai()`.
  - **Uji minimal (0 error):** scan filesystem & boot via `project_run(mode="main")` sampai `mainmenu.tscn` terverifikasi `status="live"` dengan 0 error parse/compile/runtime di `editor` dan `game`.
- **Perbaikan bug PauseMenu Quit/Restart saat dialog aktif (2026-12-03):**
  - `script/pause_menu.gd`, `script/mainmenu.gd`, `script/glitch_layer.gd`, `script/act1/act1_progress.gd`, `script/kamar.gd`: tombol `Back` (Quit ke Main Menu) dan `Restart` kini membatalkan coroutine berantai (`Act1Progress.flow_epoch` / `cancel_active_flows()`), membersihkan efek `Glitch.stop_all()` & menghentikan `AudioManager` (saat Back), serta memanggil `Dialogic.end_timeline(true)` + `Dialogic.clear(1)` + melepas layout node Dialogic sebelum pindah/reload scene (`mainmenu.gd` juga membersihkan sisa layout di `_ready()`).
  - **Hasil uji runtime (0 error editor/game):** diuji `Mainmenu → New Game → Kamar (dialog A1_1_C1 aktif) → Esc → Back` (kembali ke `mainmenu.tscn` bersih tanpa box dialog/potret tersisa), lalu `New Game → dialog aktif → Esc → Restart` (`kamar.tscn` reload bersih tanpa box dialog tersisa atau memicu `A1_2`).
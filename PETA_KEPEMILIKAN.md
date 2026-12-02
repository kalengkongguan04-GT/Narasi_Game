# Peta Kepemilikan Proyek (v2)

> Berlaku untuk SEMUA AI dan manusia. Dibaca di awal setiap sesi.
> Tiga AI tidak bisa saling melihat. Satu-satunya "komunikasi" adalah file di repo ini setelah `git pull`.

## 1. Tiga jalur

| Jalur | Pemegang | Tugas utama (urutan prioritas) |
|---|---|---|
| **A** | **Emir** | 1) Alur loop Act 1 (4B lalu 4C). 2) Variabel baru. 3) Integrasi Act 1 > Act 2 > Act 3. |
| **B** | **Nopal** | 1) **Act 2** (dialog dan script). 2) Visual ruangan (kalau waktu ada). |
| **C** | **Romi** | 1) Uji ekspor build (cepat). 2) **Act 3** (dialog dan script). 3) Audio (kalau waktu ada). |

Tester: siapa pun yang sedang menunggu. Catat bug di `catatan/bug.md`.

## 2. Wilayah tiap jalur (HANYA path ini yang boleh diubah)

**Jalur A (Emir)**
- `dialog/act1/**`, `dialog/karakter/**`
- `script/**` KECUALI `script/act2/**`, `script/act3/**`, `script/audio/**`
- `project.godot`, `CATATAN_PROYEK.md`
- `kunci/A.md`, `docs/prompt/**`

**Jalur B (Nopal)**
- Act 2: `dialog/act2/**`, `script/act2/**`, `scene/act2/**` (hanya scene tes)
- Visual: `scene/kamar.tscn`, `scene/ruang_kerja.tscn`, `scene/act1/ruang_tamu.tscn`,
  `scene/act1/visual/**`, `assets/act1/gambar/**`
- `catatan/jalur_B.md`, `kunci/B.md`

**Jalur C (Romi)**
- Act 3: `dialog/act3/**`, `script/act3/**`, `scene/act3/**` (hanya scene tes)
- Audio dan build: `script/audio/**`, `scene/audio/**`, `assets/act1/audio/**`,
  `export_presets.cfg`, `docs/CARA_JALANKAN_DEMO.md`
- `catatan/jalur_C.md`, `kunci/C.md`

## 3. Wilayah beku (tidak ada yang boleh mengubah tanpa keputusan PM)
- `addons/**`, `new-game-project/**`, `.gitignore`
- Semua scene menu dan UI, `scene/Player.tscn`, `scene/Room_2.tscn`
- `test_glitch.*`, `test_pintu.*`
- `project.godot`: HANYA Jalur A yang boleh mengubah dan meng-commit.

## 4. Kontrak antar jalur (jangan dilanggar)

1. **Tidak ada scene baru untuk Act 2 dan 3.** Layout sama dengan Act 1. Act 2 dan 3 memakai
   `scene/kamar.tscn`, `scene/ruang_kerja.tscn` (sebagai kantor), dan `scene/act1/ruang_tamu.tscn`,
   dengan dialog berbeda. Pindah scene lewat `AnimasiUi.ganti_scene(...)`, meniru pola yang sudah ada.
2. **Pintu masuk tiap babak (kontrak fungsi):**
   - `script/act2/act2_manager.gd` memakai `class_name Act2Manager` dengan `static func mulai() -> void`
   - `script/act3/act3_manager.gd` memakai `class_name Act3Manager` dengan `static func mulai() -> void`
   - Jalur A memanggil `Act2Manager.mulai()` di akhir Loop 4. Act2Manager memanggil `Act3Manager.mulai()` di akhir.
   - File stub sudah disediakan di repo. Pemiliknya mengisinya, tidak mengganti nama kelas atau fungsinya.
3. **Variabel Dialogic baru** (didaftarkan Jalur A di `project.godot`; jalur lain DILARANG mendaftarkan):
   `babak` (angka, default 1), `hasil_turning_point` ("hakim" atau "pasrah"),
   `jawaban_istri` ("jujur" atau "membela"), `jawaban_anak` ("jujur" atau "membela"),
   `ending_akhir` ("ending1", "ending2", "ending3").
   Act 2 dan 3 mengisi `babak` = 2 atau 3 di awal. Script Act 1 hanya aktif saat `babak == 1`
   (Jalur A yang menjaga ini).
4. **Aturan Dialogic untuk timeline baru:** mulai timeline lewat PATH PENUH (`res://dialog/act2/...dtl`),
   JANGAN memakai jump antar-timeline berdasarkan nama, karena pendaftaran timeline ada di `project.godot`
   yang tidak boleh kalian ubah. Karakter baru (`DarkMC`, `Tamu`) dibuat Jalur A di `dialog/karakter/`.
   Karakter lain yang diperlukan: pakai yang sudah ada atau Narasi biasa.
5. **Jalur B (visual) tidak boleh** mengganti nama, menghapus, memindahkan induk, atau melepas script
   dari node yang sudah ada. Node interaktif dan Marker2D tidak boleh dipindah posisinya. Visual baru
   ditaruh di node baru `Visual` sebagai anak pertama root dengan z_index negatif.
6. **Sinyal Dialogic** per awalan: `glitch_*` dan `pojok_*` (efek, sudah ada), `sfx_<nama>`, `bgm_<nama>`,
   `bgm_stop` (didengarkan AudioManager milik Jalur C). Sinyal alur lain milik Jalur A.
7. **Jalur A tidak boleh** mengedit file `.tscn`. Kalau butuh node di scene, tulis di
   `catatan/permintaan_A.md`.

## 5. Protokol sesi untuk AI
1. Jalankan `git pull`, lalu baca file ini, semua `kunci/*.md`, dan `catatan/jalur_*.md`.
2. Tulis `kunci/<jalurmu>.md`: apa yang dikerjakan dan file yang akan disentuh.
3. SEBELUM mengubah file apa pun, cek bahwa path-nya ada di wilayah jalurmu. Kalau tidak: BERHENTI,
   tulis di `catatan/jalur_<X>.md` bagian "Permintaan ke jalur lain", lalu lapor.
4. JANGAN `git add`, commit, atau push. Itu tugas manusia.
5. Selesai: perbarui `kunci/<jalurmu>.md` (Status SELESAI + daftar file). Laporan maksimal 10 baris.

## 6. Protokol manusia (git, GitHub Desktop)
- **Sebelum mulai:** Fetch origin, lalu Pull origin kalau ada.
- **Cek isi tab Changes:** hanya centang file di wilayah jalurmu. Jangan pernah centang semua.
- File di luar wilayah (misalnya `project.godot` yang berubah sendiri) JANGAN dicentang. Klik kanan, lalu **Discard changes**
  (khusus untuk Jalur B dan C).
- Commit kecil, lalu Pull origin sekali lagi, lalu Push origin. Jangan pernah force push.
- Kalau konflik muncul: berhenti dan kabari PM.
- Commit `kunci/<jalurmu>.md` segera saat memulai tugas.

Centang ini saja per jalur:
- **Emir:** `dialog/act1`, `dialog/karakter`, `script` (kecuali act2, act3, audio), `project.godot`, `CATATAN_PROYEK.md`, `kunci/A.md`
- **Nopal:** `dialog/act2`, `script/act2`, `scene/act2`, scene Kamar/Ruang Kerja/Ruang Tamu, `assets/act1/gambar`, `catatan/jalur_B.md`, `kunci/B.md`
- **Romi:** `dialog/act3`, `script/act3`, `scene/act3`, `script/audio`, `scene/audio`, `assets/act1/audio`, `export_presets.cfg`, `docs/CARA_JALANKAN_DEMO.md`, `catatan/jalur_C.md`, `kunci/C.md`

## 7. Jadwal (perkiraan, demo 09.00)
| Jam | Kegiatan |
|---|---|
| Sekarang | Emir: 4B, 4C. Nopal: Act 2. Romi: uji ekspor cepat lalu Act 3. |
| ~19.30 | **Titik kunci 1:** Act 1 dimainkan sampai Loop 4. Commit "Act 1 stabil". |
| ~19.30 sampai 01.00 | Emir: variabel baru (prompt A-1). Nopal dan Romi menyelesaikan dialog dan script Act 2 dan 3. |
| ~01.00 | **Titik kunci 2:** Nopal dan Romi push. Emir pull, lalu jalankan integrasi (prompt A-2). |
| 01.00 sampai 03.00 | Tester main penuh dari menu, tiap ending. |
| 03.00 | **FITUR DIBEKUKAN.** Hanya perbaikan bug di wilayah masing-masing. |
| 05.00 sampai 07.00 | Ekspor build final, uji di laptop demo, rekam video cadangan, istirahat. |

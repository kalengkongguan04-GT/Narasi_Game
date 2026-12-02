# Catatan Jalur C (Audio dan Build)
(diisi oleh AI Jalur C: API AudioManager, baris Autoload untuk Jalur A, status export)

## Serah Terima Pengecilan 3 Scene Ruangan (2026-12-03, arahan PM)
Atas permintaan PM untuk mengecilkan ukuran ruangan menjadi `1/3` lebar awal (`1920 → 640 px`) agar ruangan terasa lebih sempit dan dekat saat dialog:

1. **Standar geometri baru di `scene/kamar.tscn`, `scene/ruang_kerja.tscn`, dan `scene/act1/ruang_tamu.tscn`:**
   - Ditambah node `Camera2D` pada root masing-masing scene: `position = Vector2(960, 677)`, `zoom = Vector2(2.4, 2.4)`.
   - `dinding` (`StaticBody2D`, `collision_layer = 4`): `position = Vector2(960, 662)`, `scale = Vector2(1, 1)` (skala aneh sebelumnya `9.142445 x 0.25456858` dirapikan ke `1, 1`).
   - `dinding/Dinding` (`Sprite2D`): `scale = Vector2(0.6667, 0.9)` → ukuran world `640 × 288 px`, rentang ruangan **`x = 640 .. 1280`**, atas dinding `y = 518`, permukaan lantai `y = 775`.
   - Ditambah collider dinding samping `dinding/BatasKiri` (`position = Vector2(-330, 0)`, `size = 20×320`) dan `dinding/BatasKanan` (`position = Vector2(330, 0)`, `size = 20×320`) supaya Player berhenti di `x ≈ 666 .. 1254`.
   - Nama node, hierarki `Marker2D`, script terpasang, dan koneksi signal **tidak diubah**.

2. **Posisi node saat ini (rentang ruangan `x = 640 .. 1280`):**
   - `scene/kamar.tscn`: `jendela` (`x=705`, scale `1.4`), `foto_keluarga` (`x=815`, scale `1.4`), `cermin` (`x=925`, scale `1.4`), `pintu` & `pintu_dalam_ruang_kamar_marker` (`x=1045`), `player` (`1155, 724`), `kasur` (`1195, 705`, `Sprite2D` offset `(0, 38)` scale `2.4`). *(Sudah diuji buka di runtime `kamar.tscn`: 0 error, proporsi bersih.)*
   - `scene/ruang_kerja.tscn`: `Pintu` (`x=735`, marker offset `0, 17`), `player` (`735, 723`), `Meja` & `komputer` (`x=960`), `kalender` (`x=1155`). *(Belum di-run terpisah; disamakan dengan geometri `kamar.tscn`.)*
   - `scene/act1/ruang_tamu.tscn`: `Pintu` (`x=755`, marker offset `0, 17`), `player` (`755, 723`), `JudulPlaceholder` (`785, 560`, font size `20`), `tv` (`x=1075`). *(Belum di-run terpisah; disamakan dengan geometri `kamar.tscn`.)*

## Permintaan ke jalur lain
- **Untuk Jalur A / Jalur B (lanjutan dari PM):** PM berencana merapikan tata letak di `kamar.tscn` (memindah `pintu` + `pintu_dalam_ruang_kamar_marker` ke **paling kiri** dekat `x ≈ 690–710`, lalu mendekatkan objek interaktif tepat di sebelah `kasur` agar pemain langsung sadar objek bisa diinteraksi) serta penyesuaian timeline & NPC muncul saat dialog. Gunakan batas `x = 640 .. 1280` dan jaga path `Marker2D` tetap utuh.

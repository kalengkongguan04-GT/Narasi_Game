# Catatan Jalur C (Audio, Ruangan, & Act 2–3)

## 1. AudioManager (Siap Didaftarkan Jalur A)
- File: `scene/audio/audio_manager.tscn` & `script/audio/audio_manager.gd`
- Baris Autoload untuk `project.godot` (letakkan **di bawah `Dialogic`**):
  - Nama Autoload: `AudioManager` → Path: `res://scene/audio/audio_manager.tscn`
- Sinyal Dialogic yang didengarkan otomatis:
  - `[signal arg="bgm_<nama>"]` → putar BGM `<nama>` (tanpa restart jika lagu sama sedang diputar)
  - `[signal arg="bgm_stop"]` → fade-out & stop BGM
  - `[signal arg="sfx_<nama>"]` → putar one-shot SFX `<nama>`
- Pengaturan BGM per Act (bisa dipanggil lewat signal di awal timeline atau lewat node `/root/AudioManager`):
  - `act1`, `act2`, `act3` (atau `play_act_bgm(1|2|3)`, `play_bgm("nama")`, `stop_bgm()`)
- Penambahan/penggantian lagu cukup menaruh `.ogg` / `.wav` / `.mp3` di `assets/act1/audio/bgm/` dan `assets/act1/audio/sfx/`, atau mengedit dictionary `bgm_tracks` / `sfx_tracks` di Inspector `scene/audio/audio_manager.tscn`. Aman walau file audio belum diisi (hanya log ringan, tidak error).

## 2. Pembaruan Karakter Dialogic
- `dialog/karakter/Istri.dch`: `display_name = "Risa"`, `nicknames = ["Istri", "Risa"]`, portrait `res://NPC/istri_dialog_pose.png` terpasang.
- `dialog/karakter/Anak.dch`: `display_name = "Ridi"`, `nicknames = ["Anak", "Ridi"]`.

## 3. Pembaruan 3 Scene Ruangan (`x = 640 .. 1280`, `Camera2D zoom 2.4`)
- `scene/kamar.tscn`:
  - `pintu` + `pintu_dalam_ruang_kamar_marker` (`x=700`, paling kiri); `jendela` (`835`), `foto_keluarga` (`965`), `cermin` (`1100`), `player` (`1155`), `kasur` (`1195`, punya `Area2D` & `Label` `[E]`).
  - Node NPC diam (`visible = false` default): `NPCs/Risa`, `NPCs/Ridi`, `NPCs/MCMasaLalu`.
- `scene/ruang_kerja.tscn`:
  - Node baru: `lemari` (`x=1200`, punya `Area2D` & `Label` `[E]`).
  - Node NPC diam: `NPCs/MCMasaLalu` (di dekat meja kerja).
- `scene/act1/ruang_tamu.tscn`:
  - Node baru: `jam_dinding` (`x=855`, punya `Area2D` & `Label` `[E]`) dan `PintuKeluar` (`x=1215`, punya `Area2D` & `Label` `[E]`, sudah terhubung ke `_on_area_2d_body_entered_pintu_keluar` / `_exited_pintu_keluar`).
  - Node NPC diam (`visible = false` default): `NPCs/Risa`, `NPCs/Ridi`, `NPCs/Tamu`, `NPCs/DarkMC`.
- Catatan untuk `ruang_kerja.gd`, `kamar.gd`, `ruang_tamu.gd`: hubungkan signal `body_entered`/`body_exited` untuk `$kasur/Area2D`, `$lemari/Area2D`, dan `$jam_dinding/Area2D` langsung via script di `_ready()`.

## Permintaan ke jalur lain
- **Jalur A (Emir):** Pull commit Tahap 1 ini, daftarkan Autoload `AudioManager` di bawah `Dialogic` pada `project.godot`, lalu kerjakan revisi timeline & logika **Act 1 (`A1.1` – `A1.20.C5`)** secara paralel sementara Jalur C mengerjakan **Act 2 (`A2.1` – `A2.12`) & Act 3 (`A3.1` – `A3.5`)**.

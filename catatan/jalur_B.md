# Catatan Jalur B (Visual & Act 2)
(diisi oleh AI Jalur B: inventaris node, keputusan visual, permintaan ke jalur lain)

## Progres Act 2 (2026-12-02)
- 6 timeline Act 2 dibuat di `dialog/act2/`: `a2_01_kamar_ibu.dtl`, `a2_02_kantor.dtl`, `a2_03_pagi.dtl`, `a2_04_malam.dtl`, `a2_05_ruang_tamu.dtl`, `a2_06_turning_point.dtl`.
- `script/act2/act2_manager.gd` (`Act2Manager.mulai()`) diisi: set `babak = 2`, jalankan 6 langkah berurutan via `AnimasiUi.ganti_scene(...)` + `Dialogic.start(PATH_PENUH)`, lalu memanggil `Act3Manager.mulai()`.
- Scene & script tes dibuat di `scene/act2/test_act2.tscn` dan `script/act2/test_act2.gd`.
- **Hasil uji runtime penuh (setelah pull A-1 dari Jalur A, 0 error/warning game):**
  - Ke-6 langkah berjalan berurutan sesuai scene (`kamar` → `ruang_kerja` → `kamar` → `kamar` → `ruang_tamu` → `a2_06_turning_point` di `ruang_tamu`), guard `babak == 2` menahan interaksi Act 1, signal `pojok_on`/`pojok_off` dan `glitch_sedang` berjalan, dan akhir urutan mencetak `Act3Manager.mulai() masih stub. Isi oleh Jalur C.`.
  - Kedua pilihan di `a2_06_turning_point.dtl` teruji: `"Aku siap dihakimi."` mengisi `hasil_turning_point = "hakim"`, dan `"Aku menyesal. Memang seharusnya begini."` mengisi `hasil_turning_point = "pasrah"`.

## Cara Menggabungkan dengan Jalur A (Tahap A-2)
- Kontrak `Act2Manager.mulai()` sudah siap pakai dan teruji; Jalur A tinggal memanggil `Act2Manager.mulai()` di akhir Loop 4.

## Permintaan ke jalur lain
- Tidak ada permintaan tambahan untuk Act 2.

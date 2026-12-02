Folder Audio Game (Jalur C)
===========================

Cara mengganti / menambah audio tanpa mengubah script:
1. Taruh file `.ogg`, `.wav`, atau `.mp3` di folder:
   - BGM: `assets/act1/audio/bgm/<nama>.ogg` (atau `.wav` / `.mp3`)
   - SFX: `assets/act1/audio/sfx/<nama>.wav` (atau `.ogg` / `.mp3`)
2. Nama bawaan yang dipakai timeline Act 1-3:
   - BGM per Act: `act1`, `act2`, `act3`
   - BGM adegan/cutscene: `kecelakaan`, `memori`, `error`, `sunyi`
   - SFX adegan: `rem_benturan`, `ketukan`, `error_komputer`, `glitch`
3. Di timeline `.dtl`, cukup panggil:
   - `[signal arg="bgm_<nama>"]` untuk mengganti musik
   - `[signal arg="bgm_stop"]` untuk mematikan musik
   - `[signal arg="sfx_<nama>"]` untuk memutar efek suara
4. Atau edit path langsung di Inspector node `AudioManager` (`scene/audio/audio_manager.tscn`).

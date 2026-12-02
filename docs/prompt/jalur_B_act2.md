# Jalur B (Nopal): ACT 2 (prioritas utama)

Sesi Antigravity Nopal: tulis "Baca PETA_KEPEMILIKAN.md dan docs/prompt/jalur_B_act2.md, lalu kerjakan sebagai Jalur B."
Visual ruangan (docs/prompt/jalur_B.md) dikerjakan SETELAH Act 2 selesai, kalau waktu ada.

## Prompt (tempel)
```
Kamu adalah JALUR B (Nopal), tugas ACT 2. Baca PETA_KEPEMILIKAN.md dan
CATATAN_PROYEK.md. Jalankan git pull, baca semua kunci/*.md dan
catatan/jalur_*.md. Tulis kunci/B.md. JANGAN git add, commit, atau push.

WILAYAHMU: dialog/act2/**, script/act2/**, scene/act2/** (HANYA scene
tes), catatan/jalur_B.md, kunci/B.md. DILARANG menyentuh project.godot,
script lain, dialog/act1 atau dialog/karakter, scene lain. Kalau ragu,
BERHENTI dan tanya.

ATURAN TEKNIS:
- Layout SAMA dengan Act 1: pakai scene yang sudah ada: kamar.tscn,
  ruang_kerja.tscn (sebagai kantor), act1/ruang_tamu.tscn. Pindah scene
  lewat AnimasiUi.ganti_scene, meniru pola di script/act1/. Tanpa scene
  baru.
- Mulai timeline lewat PATH PENUH (res://dialog/act2/....dtl). JANGAN
  memakai jump antar-timeline berdasarkan nama. Tiru sintaks dari
  file .dtl yang sudah jalan (komputer.dtl, tv.dtl, kamar_pilihan.dtl,
  ending_tidur.dtl). Jangan menebak.
- Karakter yang tersedia: MC, Istri, Anak, Tamu, DarkMC. Karakter
  lain: Narasi biasa. Dialog Istri dan Anak adalah PLACEHOLDER.
- Variabel Dialogic: babak, hasil_turning_point. Variabel ini
  didaftarkan Jalur A; JANGAN mendaftarkan sendiri. Kalau belum
  terdaftar saat tes, lapor dan berhenti menguji, jangan memperbaiki
  project.godot.
- Pengisi script/act2/act2_manager.gd: JANGAN ganti class_name
  Act2Manager atau static func mulai(). Isinya:
  1. Dialogic.VAR babak = 2.
  2. Jalankan 6 langkah di bawah berurutan: pindah scene dengan
     fade, tunggu Dialogic idle, mulai timeline, tunggu selesai.
  3. Di akhir, panggil Act3Manager.mulai().

6 LANGKAH ACT 2 (file timeline, scene, isi). POV MC adalah hantu.
Tulis ke dialog/act2/:

a2_01_kamar_ibu.dtl (scene kamar)
  Narasi: "(MC kembali berada di kamar. Tidak ada yang bisa melihatnya.)"
  Anak: "Ibu... Ayah marah-marah lagi."
  Istri: "Sudah, sudah. Ayah hanya sedang emosi. Nanti juga kembali
  seperti biasa."
  Anak: "Tapi Ayah menakutkan tadi."
  Istri: "Ibu tahu. Tenang ya, ada Ibu di sini."
  MC: "Mereka tidak bisa mendengarku."
  MC: "Akulah yang membuatnya menangis."

a2_02_kantor.dtl (scene ruang_kerja sebagai kantor)
  (kirim signal pojok_on di awal)
  Narasi: "(Kantor. MC di masa lalu duduk di depan komputer, fokus
  penuh tanpa sepatah kata pun. Layar bergetar oleh glitch.)"
  MC: "Kenapa kamu bersikap begitu acuh?"
  MC: "Semua di sekitarmu runtuh, tapi kamu tidak menoleh sama sekali."
  (kirim signal pojok_off di akhir)

a2_03_pagi.dtl (fade hitam sebentar, scene kamar, pagi)
  Narasi: "(Pagi hari di kamar.)"
  Istri: "Apakah kamu ingin mengantarku pergi keluar?"
  Narasi: "(MC di masa lalu menjawab tanpa menoleh.)"
  Narasi: "MC masa lalu: \"Tidak, kamu bisa pergi sendiri saja.\""
  Istri: "Baiklah."
  Narasi: "(Istri pergi keluar rumah sendirian.)"
  MC: "Tunggu... jangan pergi sendirian."

a2_04_malam.dtl (scene kamar, malam)
  Narasi: "(Malam hari. Ada ketukan di pintu.)"
  Tamu: "Maaf mengganggu. Istri Anda mengalami kecelakaan mobil. Beliau
  dibawa ke rumah sakit."
  Narasi: "(MC di masa lalu membeku, tidak mampu berkata apa-apa.)"
  (kirim signal glitch_sedang)
  Narasi: "(Kenyataan pahitnya: istrinya meninggal pada saat kejadian itu.)"
  Narasi: "(MC di masa lalu mengurung diri di kamar. Tidak keluar.)"
  MC: "Aku hanya bisa menyaksikan diriku sendiri tak berdaya."

a2_05_ruang_tamu.dtl (scene ruang_tamu)
  Anak: "Ibu... Ibu di mana?"
  Narasi: "(Anak menangis sendirian di ruang tamu.)"
  MC: "Anakku..."
  MC: "Bahkan menjadi seorang ayah pun aku gagal."
  Narasi: "(MC berusaha memeluk anaknya, tapi tangannya menembus. Ia
  hanyalah hantu.)"
  Narasi: "Layar menjadi hitam."
  Narasi: "(Kilas balik: di masa lalu yang lebih jauh, MC pernah
  mengalami hal serupa.)"

a2_06_turning_point.dtl (tetap di ruang_tamu atau layar hitam)
  DarkMC: "Kamu sudah melihat semuanya."
  DarkMC: "Sekarang jawab. Apa yang akan kamu lakukan dengan semua ini?"
  Pilihan (Choice):
    "Aku siap dihakimi."
      set {hasil_turning_point} = "hakim"
      DarkMC: "Baik. Ikut aku."
    "Aku menyesal. Memang seharusnya begini."
      set {hasil_turning_point} = "pasrah"
      DarkMC: "Menyesal tanpa memperbaiki bukanlah jawaban."

TES (setelah variabel terdaftar oleh Jalur A): buat scene tes
scene/act2/test_act2.tscn dengan script kecil di script/act2/ yang
memanggil Act2Manager.mulai(). Jalankan, pastikan 6 langkah berjalan
berurutan, kedua pilihan di langkah 6 mengisi hasil_turning_point
dengan benar, dan tidak ada error. Karena Act3Manager masih stub,
akhir tes hanya mencetak teks stub.

Selesai: perbarui kunci/B.md (SELESAI + file), lalu laporan maksimal
10 baris: file yang diubah, hasil tes, masalah. Berhenti dan tunggu.
```

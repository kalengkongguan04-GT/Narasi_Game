# Jalur C (Romi): ACT 3 (prioritas utama)

Sesi Antigravity Romi: tulis "Baca PETA_KEPEMILIKAN.md dan docs/prompt/jalur_C_act3.md, lalu kerjakan sebagai Jalur C."
Audio dan build (docs/prompt/jalur_C.md) dikerjakan SETELAH Act 3 selesai, kecuali uji ekspor cepat yang
sebaiknya kamu lakukan sendiri di Godot (Project > Export) selagi AI menulis Act 3.

## Prompt (tempel)
```
Kamu adalah JALUR C (Romi), tugas ACT 3. Baca PETA_KEPEMILIKAN.md dan
CATATAN_PROYEK.md. Jalankan git pull, baca semua kunci/*.md dan
catatan/jalur_*.md. Tulis kunci/C.md. JANGAN git add, commit, atau push.

WILAYAHMU: dialog/act3/**, script/act3/**, scene/act3/** (HANYA scene
tes), catatan/jalur_C.md, kunci/C.md. DILARANG menyentuh project.godot,
script lain, dialog/act1, dialog/karakter, scene lain. Kalau ragu,
BERHENTI dan tanya.

ATURAN TEKNIS:
- Layout SAMA dengan Act 1. Ruang putih = layar putih lewat Dialogic
  (background putih) di atas scene kamar.tscn, tanpa scene baru.
  Pindah scene lewat AnimasiUi.ganti_scene, meniru pola di
  script/act1/. Pastikan teks tetap terbaca di latar putih.
- Mulai timeline lewat PATH PENUH. JANGAN memakai jump antar-timeline
  berdasarkan nama. Tiru sintaks dari file .dtl yang sudah jalan
  (ending_tidur.dtl, kamar_pilihan.dtl). Jangan menebak.
- Karakter yang tersedia: MC, Istri, Anak, DarkMC. Lain-lain: Narasi.
- Variabel Dialogic: babak, hasil_turning_point, jawaban_istri,
  jawaban_anak, ending_akhir. Didaftarkan Jalur A; JANGAN
  mendaftarkan sendiri. Kalau belum terdaftar saat tes, lapor dan
  berhenti menguji.
- Pengisi script/act3/act3_manager.gd: JANGAN ganti class_name
  Act3Manager atau static func mulai(). Alurnya:
  1. Dialogic.VAR babak = 3.
  2. Kalau hasil_turning_point == "pasrah": jalankan a3_ending2.dtl.
  3. Kalau "hakim": jalankan a3_01_pembuka.dtl lalu
     a3_02_penghakiman.dtl, lalu tentukan ending: jawaban_istri dan
     jawaban_anak sama-sama "jujur" > a3_ending1.dtl; selain itu >
     a3_ending3.dtl.
  4. Setelah ending selesai: isi ending_akhir ("ending1"/"ending2"/
     "ending3"), layar teks "TAMAT", lalu kembali ke mainmenu.tscn
     dengan Dialogic.VAR.reset() dan reset status Act1Progress,
     meniru pola akhir ending_tidur.

ISI DIALOG (tulis ke dialog/act3/):

a3_01_pembuka.dtl (layar putih)
  Narasi: "(Sebuah ruangan putih tanpa ujung. MC berdiri berhadapan
  dengan Dark MC.)"
  DarkMC: "Akhirnya kita sampai di sini."
  DarkMC: "Di ruangan ini tidak ada yang bisa kamu sembunyikan."
  DarkMC: "Semua ingatan, semua perasaan, semua tindakan yang selama
  ini kamu hindari."

a3_02_penghakiman.dtl
  DarkMC: "Hari itu istrimu memintamu menemaninya pergi. Kamu menolak
  dengan dingin. Apa yang ingin kamu katakan?"
  Pilihan (Choice):
    "Aku salah. Aku menolaknya karena egois dan tidak peduli."
      set {jawaban_istri} = "jujur"
    "Aku sedang tertekan karena dipecat. Itu bukan sepenuhnya salahku."
      set {jawaban_istri} = "membela"
  DarkMC: "Dan anakmu? Ia kehilangan ibunya, dan ayahnya tidak ada di
  sampingnya."
  Pilihan (Choice):
    "Aku gagal menjadi ayah baginya. Itu sepenuhnya tanggung jawabku."
      set {jawaban_anak} = "jujur"
    "Aku juga sedang berduka. Aku tidak sanggup."
      set {jawaban_anak} = "membela"
  DarkMC: "Aku sudah mendengar semuanya. Sekarang waktunya kenyataan."
  Narasi: "(Ruangan putih perlahan memudar.)"

a3_ending1.dtl
  Narasi: "(Di sebuah kamar rumah sakit, seorang ayah yang telah
  menyadari kesalahannya perlahan membuka matanya dari tidur panjang.)"
  Narasi: "Kali ini ia bertekad memperbaiki segalanya."
  Narasi: "ENDING 1: Kesadaran Penuh"

a3_ending2.dtl
  DarkMC: "Kamu memilih menerima semuanya begitu saja. Penyesalan yang
  tidak diikuti perbaikan tidak membawa siapa pun kembali."
  Narasi: "(Di sebuah kamar rumah sakit, bunyi mesin di samping ranjang
  berubah menjadi satu garis panjang.)"
  Narasi: "ENDING 2: Terjebak Tanpa Pelajaran"

a3_ending3.dtl
  Narasi: "(Di sebuah kamar rumah sakit, seorang ayah membuka matanya.
  Tapi ada sesuatu yang mengganjal di dadanya.)"
  Narasi: "Ada hal yang belum benar-benar ia akui."
  Narasi: "ENDING 3: Kesadaran yang Mengganjal"

TES (setelah variabel terdaftar oleh Jalur A): buat scene tes
scene/act3/test_act3.tscn dengan script kecil di script/act3/ yang
memanggil Act3Manager.mulai() dengan nilai variabel diset manual untuk
mencoba 4 kasus: pasrah, hakim+jujur+jujur, hakim+jujur+membela, dan
hakim+membela+membela. Pastikan tiap kasus menuju ending yang benar,
kembali ke menu, dan tidak ada error.

Selesai: perbarui kunci/C.md (SELESAI + file), lalu laporan maksimal
10 baris: file yang diubah, hasil tes tiap kasus, masalah. Berhenti
dan tunggu.
```

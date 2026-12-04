# Matematika, proporsi, persepsi dan kreasi

Mulai dengan [formula registry F01–F48](../mathematics/formulas.md) dan [boundary conditions](../mathematics/formulas.md). Pilih formula lewat kebutuhan dan preconditions. Catat panjang dalam simpulan dengan satuan yang cocok. Untuk rasio, persentase, posisi, distribusi atau transform, pastikan denominator, frame, domain dan urutan operasi sah. Setelah derivasi, periksa apakah output memenuhi batas yang terpisah dari model.

## Proportional design

Pilih anchor positif, makna, unit, scope, dan kandidat pangkat `K` sebelum membandingkan nilai. Gunakan F01–F05 untuk kandidat dan review penyimpangan, F42 saat bentuk residualnya berlaku. Pertahankan empat peran angka: fakta/source, hard constraints, nilai turunan, dan discretionary candidate. Jika implementation memberi used value berbeda dari declared/candidate, catat ketiganya.

If discrete candidates are outside hard bounds, change anchor or representation with a justified reason, or record a deviation when proportional preference is soft.

## Dari hubungan ke alternatif

1. Abstraksikan tujuan, peran, sumber dan invarian. Pisahkan hal yang bergantung pada medium, audiens, layout atau asumsi sumber.
2. Bangun beberapa alternatif melalui kombinasi, analogi, transformasi, substitusi, inversi atau reduksi. Setiap alternatif mengubah keputusan mekanisme yang dapat diamati. Dalam konsultasi layout, stacked list untuk scannability dan split comparison untuk keputusan simultan adalah mekanisme berbeda.
3. Tolak kandidat yang melanggar hard obligations. Lacak trade-off dalam hal tugas, akses, biaya perhatian, hierarki, keterbacaan dan pemeliharaan. Jika dua hasil layak, pilih yang paling cocok dengan prioritas dan alasan pengguna.
4. Pertahankan konsistensi fungsi dan glyph/label. Gunakan ukuran, shape, rhythm, depth, constraint dan warna sebagai penyampai informasi. Amati hasil visual bila bisa, lalu lakukan koreksi lokal. Tandai penilaian optik sebagai penilaian kontekstual atau hasil pengamatan.

## Penilaian persepsi yang terukur

- Geometric center, centroid area, centroid raster berbobot, dan optical balance punya definisi berbeda. Gunakan yang sesuai, uji negative space, kontras dan actual bounding box. Untuk komparasi manusia, nyatakan konteks tampilan dan tugas.
- Ukur adjacency dan spacing untuk mengecek grouping, lalu cari cue yang bisa bertentangan seperti alignment yang menghubungkan konten lintas grup. Periksa ulang setelah teks panjang atau reflow.
- Gunakan kontras aktual pasangan yang applicable, termasuk compositing. Perkiraan perhatian juga dipengaruhi urutan, lokasi, skala, kebaruan dan motion. Sediakan makna stabil tanpa mengandalkan warna atau efek wajib.
- Bangun depth lewat peran surface, edge, bayangan atau overlap. Verifikasi layer paint dan hit owner memakai predikat masing-masing.

Kamus [perception](../knowledge/perception.md), [creation](../knowledge/creation.md) dan [generative mechanisms](construction.md) memuat mekanisme dasar dan batasnya.

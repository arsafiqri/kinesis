# Inquiry dan jawaban operasional

## Inquiry

Mulai dari ketidakpastian yang bisa mengubah hasil. Jadikan pertanyaan internal sebagai pemilihan input, bukan daftar universal. Dengan brief “rapikan modal”, periksa tugas apa yang dilakukan, pola dialog apa yang berlaku, konten dan kontrol kritis, bentuk viewport saat gagal, serta bukti yang sebenarnya tersedia. Jika user hanya meminta perubahan jarak dan konten sudah jelas, jawaban dapat langsung menggunakan perubahan yang bisa dibalik.

Ikat setiap pertanyaan ke `ID, target, condition, required input, decision it changes, criterion, owner`. Jawab dari brief, artefak atau pengetahuan yang dapat ditelusuri sebelum bertanya. Bila satu input belum ada, tetapkan asumsi eksplisit dan bandingkan dampak, kecuali checkout, data sensitif, akses, atau operasi berisiko membutuhkan keputusan pengguna. Klasifikasikan data yang hilang sebagai INPUT_NEEDED dan rekam efeknya pada kewajiban yang bergantung.

Gunakan delapan domain sebagai cara menemukan ruang yang terlewat.

| Domain | Pertanyaan yang berguna bila berlaku |
|---|---|
| G – Geometry | Apa referent ukuran, frame, unit, toleransi dan bentuk yang harus muat? |
| P – Perception | Apakah cue bermakna di salience, grouping, figure-ground, reading distance dan kondisi penampilan ini? |
| S – Structure | Bagaimana hubungan, containment dan urutan berpindah ketika objek digabung? |
| H – Human experience | Bagaimana tugas diselesaikan dengan konteks, input, literasi, akses dan recovery masing-masing? |
| D – Dynamics | Apa yang berubah antar state, pada skenario cepat/lambat, gagal, interupsi dan perubahan owner? |
| C – Creation | Mekanisme lain mana yang layak dan memberi keunggulan tertentu? |
| T – Technology | Kontrak markup, CSS, SVG, storage dan input mana yang memengaruhi keluaran dan keterbatasan bukti? |
| E – Evidence | Klaim apa yang dapat diobservasi, dan predikat independen apa yang bisa membantahnya? |

## Answer qualification contract

Gunakan aspek yang applicable. Satu jawaban singkat dapat mengikat banyak aspek dengan satu contoh. Catat N/A dengan alasan saat aspek memang tidak berlaku pada scope. Data yang belum diketahui tetap UNKNOWN.

| Aspek | Keluaran |
|---|---|
| Definition | Definisikan objek, batas, level dan identitas yang dibahas. |
| Purpose | Kaitkan kebutuhan manusia dan fungsi ke keputusan. |
| Variables | Catat input, unit, frame, asal, domain dan versi. |
| Relationships | Tentukan pemilik, arah, kondisi dan dependensi. |
| Possibilities | Uraikan varian yang mengubah hasil, termasuk kegagalan. |
| Derivation | Tunjukkan operasi yang sah dengan asumsi dan perhitungan penting. |
| Proportion | Ikat pilihan bebas ke kandidat dan deviasi yang relevan. |
| Alternatives | Salurkan trade-off ke beberapa konstruksi layak, bila membantu. |
| Decision | Pilih atau nyatakan ketidaklayakan dan alasannya. |
| Construction | Hasilkan artefak, operasi atau penjelasan yang bisa digunakan. |
| Transition | Nyatakan state awal/akhir dan interupsi bila applicable. |
| Boundaries | Batasi generalisasi, input yang hilang dan kondisi eksklusi. |
| Acceptance | Nyatakan predikat, expected, unit dan toleransi sebelum pengukuran. |
| Verification | Ikat actual evidence dan hasil ke metode, scope dan versi. |
| Correction | Isolasi penyebab dan perbaiki perubahan yang relevan. |
| Regression | Buka ulang kewajiban terdampak menurut relasi yang berlaku. |
| Residual audit | Cari cabang yang belum terjawab melalui kondisi, domain dan hasil independen. |
| Resolution | Laporkan hasil yang diterima beserta batas dan status yang masih terbuka. |

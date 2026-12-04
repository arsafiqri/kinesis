# Kualifikasi, diagnosis, koreksi

## Scope dan status

Separate the validity of an operational rule from the acceptance of an actual design instance. A sound derivation or inspection can support a model; runtime-specific claims require relevant observations. Missing evidence remains UNKNOWN or BLOCKED for that claim, not for all independent work.

Gunakan `DISCOVERED → DECOMPOSED → DERIVED → IMPLEMENTED → VERIFIED → RESOLVED` sebagai maturity bila applicable. Simpan criterion status terpisah `PASS, FAIL, UNKNOWN, BLOCKED, N/A`. Berikan alasan positif untuk N/A. Status deteksi menunjuk metode diagnosis. Sebuah uji deteksi lulus jika mampu menemukan desain yang gagal. Status terdahulu hanya berubah melalui rekaman bukti terikat versi baru.

| Bukti | Klaim yang dapat ditopang |
|---|---|
| Sumber dan kontrak | Definisi, requirements, referent dan preconditions. |
| Derivasi | Ukuran atau constraint matematis pada domain tertentu. |
| Source inspection | Sintaks, hubungan deklaratif, alur program yang dapat diikuti dari source. |
| Screenshot / capture | Hasil visual pada kondisi yang dicatat. |
| Browser / native input | Geometri runtime, repaint, event, pointer, focus, AT jika instrumennya tepat. |
| Human / field / server | Persepsi/keberhasilan tugas, performa lapangan, atau outcome backend dari pengamatan pada cakupan relevan. |

Untuk klaim aksesibilitas web, pilih success criterion yang applicable sesuai target conformance. Catat apa yang dipenuhi oleh model, markup, computed naming, fokus aktual, dan observasi AT. Gunakan keyboard convention untuk widget yang sesuai dan verifikasi penggunaan aktual bila mengklaim selesai.

## Anti-skip dan closure

1. Buat ID dari seed, parent dan alasan discovery. Simpan target instance terpisah dari ID registry.
2. Pecah bila sebuah hasil, kondisi, metode bukti atau kegagalan dapat berdiri sendiri. Contoh `I21.04.M02.01` DOM update dan `I21.04.M02.02` spoken output termasuk dua kewajiban.
3. Periksa applicability dengan sumber yang afirmatif. Untuk relasi dalam kombinasi, tambahkan kewajiban yang tidak tercakup oleh masing-masing komponen.
4. Simpan `predicate, method, expected, tolerance, condition, artifact revision, actual, result, scope`. Buktikan semua hard child yang applicable pada scope yang sama sebelum menutup parent.
5. Audit residu dan siapkan counterexample untuk cegah penutupan dari hitungan. Bila ditemukan cabang baru, buka ulang cabang yang terdampak dan simpan hasil independen dengan fingerprint tetap valid.

## Uji jawaban dan metodenya

Periksa 18 prinsip dengan memusatkan audit pada risiko. Spesifikasikan instance dan enumerasi kondisi. Saring lintas domain. Pastikan split rekursif, relasi, kondisi dan alternatif sah. Uji matematika, proporsi dan counterexample. Periksa implementasi yang diminta, acceptance terukur dan bukti aktualnya. Gunakan pemeriksaan ulang independen, regresi, residual, applicability dan closure berbasis evidence.

Rival hypothesis harus bisa mengubah keputusan. Contoh coherent wrong rule: “status empty setiap data length = 0.” Enumeration atas contoh kosong biasa akan mendukung rule tersebut. Gunakan dua hasil yang memiliki length sama dengan status authority berbeda, misalnya pending dan successful-zero. Oracle memerlukan pasangan (request state, result count), sehingga rule salah terdeteksi. Prinsip yang sama berlaku untuk `role=button` dengan action handler yang tidak mencapai keyboard, posisi retarget yang sama dengan velocity berbeda, hit geometry yang cocok dengan outline terpotong, atau target yang benar dengan versi data stale.

## Diagnosis dan regresi

Catat gejala yang bisa direproduksi, expected dan actual, dan bedakan masalah metode/harness dari masalah desain. Periksa counterexample positif dan negatif. Ubah satu faktor pengendali atau nyatakan interaksi faktor. Perbaiki pada akar penyebab sesuai fungsi dan pertahankan transaksi/fokus/data yang sah. Jalankan regresi yang dibutuhkan ulang pada kondisi asli, variasi sekitar batas, dan cabang gabungan yang terdampak. Jika hasil awal diukur dengan metode keliru, simpan data berikut penjelasan revisi. Improve the method when a counterexample reveals a recurring omission ke pekerjaan desain. Biarkan work yang independen tetap berlaku.

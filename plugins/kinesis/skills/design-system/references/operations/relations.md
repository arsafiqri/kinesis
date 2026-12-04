# Relasi dan komposisi

## Pilih relasi dari peran

Gunakan ID dan referent yang stabil. Mulai dengan pemilik, objek yang menerima dampak, dan pertanyaan yang perlu dijawab. Sebuah edge menyatakan `source, type, target, condition, invariant, changed inputs, affected obligations, evidence`. Tinggalkan `CANDIDATE` selama belum ada definisi kondisi atau arah yang berpengaruh. Pakai [typed knowledge graph](../relations/graph.md) untuk retrieval ide. Edge yang dipakai dalam keputusan membutuhkan alasan aktifnya sendiri.

| Jenis | Arah yang dipakai | Invarian yang harus diperiksa |
|---|---|---|
| Constraint of | Pemilik batas → ruang pilihan dependen | Dependen memenuhi batas pada kondisi aktif. |
| Contains, clips, or establishes coordinates | Konteks → objek terkait | Setiap mekanisme punya pemilik terpisah dan frame eksplisit. |
| Aligns to / shares edge | Referensi → objek yang diselaraskan | Kedua sisi diukur pada frame, satuan, dan jenis tepi yang sama. |
| Labels / controls | Pemilik makna atau trigger → target semantik | Identitas unik, tindakan tepat, state dan data konsisten. |
| Derives from / joins | Data revisi atau sumber ukuran → keluaran | Asal, revisi, unit, dan key tidak hilang. |
| Competes with / shares capacity | Pemilik sumber bersama → kedua kandidat | Jumlah atau urutan dinilai bersama bila kapasitas, fokus, input atau otoritas bisa konflik. |
| Before / requires | Pendahulu wajib → tindakan dependen | Penutupan mempertahankan prasyarat dan versi. |
| Invalidates | Variabel, bukti, kriteria atau konteks berubah → kewajiban | Retest hanya jika fingerprint yang relevan berubah. |

## Konstruksi mandiri dan gabungan

Tetapkan kontrak lokal untuk tiap part dengan input, output, kondisi dan batas. Komposisi memunculkan kewajiban baru jika fungsi, kapasitas, fokus atau wewenang dibagi. Buat ID yang mengacu part asal tanpa menyamakan status lokal dengan status gabungan.

For a shared container, add required child minimums and gaps; local feasibility is insufficient. Reflow or serialize only when task requirements allow. For overlays, bind anchor, containing block, topmost paint and focus owner separately; if an anchor disappears, restore focus to a meaningful surviving control.

## Propagasi dan konflik

Mulai dari perubahan yang dapat ditunjuk. Telusuri edge aktif dengan visited keys yang menyertakan objek, konteks dan revisi. Gabungkan siklus yang secara bersama membatasi kandidat, tentukan apakah solusi masih layak, lalu periksa masing-masing kondisi. Siklus dari retrieval tanpa dependensi aktual berhenti pada level kandidat. Bukti disimpan dengan fingerprint input, referent, method, scope, kriteria, versi artefak dan lingkungan. Reopen hanya jika salah satunya berubah secara material pada predikat.

Pertahankan dua edge bila arah, kondisi, operasi atau acceptance berbeda. Gabungkan duplikat hanya dengan menunjukkan kesetaraan yang berlaku dan menyimpan alias/provenance. Bila dua sumber berebut otoritas, pilih otoritas yang disebut dalam kontrak. Bila kontrak tidak menentukan otoritas, pertahankan konflik sampai sumber sah atau keputusan tersedia.

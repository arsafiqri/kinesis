# Dinamika dan waktu

Tentukan state authoritative, provisional, displayed, input, preference dan evidence sebagai sumbu yang relevan. Tetapkan event, guard, tindakan, owner, observasi dan recovery untuk tiap transisi yang memengaruhi tugas. Bedakan trigger dari efek, nilai sekarang dari komit, serta selesai dari event yang hanya menandai permulaan.

| Kondisi | Keputusan operasional |
|---|---|
| Normal | Berangkat dari initial state yang benar. Simpan outcome committed dengan identity/revision. |
| Loading dan sukses kosong | Tampilkan loading selama hasil belum ada. Empty mensyaratkan hasil sah nol item. |
| Error dan ketidakpastian | Terbitkan error hanya pada outcome yang diketahui. Untuk write yang mungkin sudah sampai, tampilkan unknown dan rekonsiliasi lewat intent yang sama. |
| Stale atau out-of-order | Filter berdasarkan owner aktif dan generation. Aborted client belum menentukan state authoritative. |
| Gesture dan interupsi | State sementara terpisah dari state committed. Cancel menghapus sementara dan melepas pointer/fokus hanya sesuai owner. |
| Reflow, rotasi, zoom, locale | Ubah layout ketika kapasitas berubah. Pertahankan makna, key, alur tugas dan action availability. |
| Reduced motion | Pertahankan meaning dan feedback. Selesaikan ke state yang tepat atau gunakan efek alternatif yang memenuhi tugas. |
| Remove / teardown | Batalkan pekerjaan yang masih dimiliki dan cegah callback lama lewat identitas/generasi. Uji pemulihan fokus saat owner hilang. |

## Kombinasi dan interupsi

Partisi kondisi melalui hasil yang bermakna. Uji gabungan yang berbagi sumber, misalnya reduced motion saat efek aktif, resize saat pan, atau hasil lama tiba setelah hasil baru. Kecualikan hanya kombinasi yang tidak berlaku atau ekuivalen pada operasi dan predikat yang sama. Tulis alasannya.

Untuk motion, ikat posisi/velositas, ruang koordinat, waktu, unit, properti dan batas. F33 menginterpolasi posisi dari easing. F48 menyediakan cubic Hermite jika posisi dan kecepatan endpoint perlu dipertahankan. Gunakan bentuk analitis atau ekstrem bila ingin membuktikan batas seluruh lintasan. Untuk sampel runtime, catat hanya titik yang diobservasi. C0 memeriksa posisi di persimpangan. C1 memeriksa vektor kecepatan satu sisi. Akses, hit, dan fokus perlu diperiksa pada scope terpisah. Bukti prefers-reduced-motion aktif pada halaman statis tidak menyelesaikan perubahan preferensi di tengah efek.


When request A is superseded by B, neither late A result nor A cleanup may change B. Unknown write outcome resolves only against matching authority. See [I22](../micro/I22.md).

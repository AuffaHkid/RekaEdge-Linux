# 05 — Custom Boot Animation RekaEdge Linux

Bukti pengembangan tema Plymouth RekaEdge, integrasi ke initramfs tambahan, dan validasi ISO revisi R4–R5. R4 dan R5 mempertahankan filesystem Live yang telah diuji sebelumnya. Desain revisi menggunakan logo transparan 520 × 260 piksel, latar midnight navy, dan 30 frame animasi loading 48 × 48 piksel.

## Daftar screenshot

| Screenshot | Bukti yang ditampilkan |
| --- | --- |
| [01-rekaedge-custom-boot-animation-preview.png](01-rekaedge-custom-boot-animation-preview.png) | Preview desain revisi RekaEdge di Builder (GIF); bukan tampilan boot aktual. |
| [02-r4-plymouth-grub-integration.png](02-r4-plymouth-grub-integration.png) | Konfigurasi normal boot R4 memuat CPIO Plymouth; pemeriksaan sintaks GRUB lulus dan Safe Graphics dipertahankan. |
| [03-r4-iso-build.png](03-r4-iso-build.png) | Proses build ISO R4 selesai melalui xorriso. |
| [04-r4-iso-validation.png](04-r4-iso-validation.png) | Checksum internal dan SHA256 lulus; kernel, initramfs asli dan dua lapisan SquashFS tidak berubah; arsip Plymouth cocok dengan hasil kustomisasi. |
| [05-r4-plymouth-service-diagnosis.png](05-r4-plymouth-service-diagnosis.png) | Live R4 berhasil masuk desktop dengan quiet splash; arsip Plymouth tersedia dan service active (exited). Perintah lspci salah opsi pada tangkapan layar; status service tidak membuktikan animasi tampil. |
| [06-r4-virtualbox-graphics-diagnosis.png](06-r4-virtualbox-graphics-diagnosis.png) | Log vmwgfx memperlihatkan peringatan kompatibilitas hypervisor serta inisialisasi DRM yang terlambat; merupakan indikasi kendala grafis, bukan bukti penyebab tunggal. |
| [07-r5-iso-build.png](07-r5-iso-build.png) | Build ISO R5 selesai; metadata El Torito BIOS dan UEFI tersedia. |
| [08-r5-final-iso-validation.png](08-r5-final-iso-validation.png) | Checksum internal dan SHA256 R5 lulus; kernel, initramfs, SquashFS, dan arsip Plymouth tidak berubah dibanding R4. Parameter plymouth.use-simpledrm=1 masuk konfigurasi normal boot. |

## Hasil dan batas verifikasi

- R4 berhasil dibangun dan lolos validasi integritas. Konfigurasi Normal Boot memuat arsip CPIO tambahan berisi tema Plymouth, sedangkan Safe Graphics tetap menjadi jalur fallback.
- Kendala tampilan animasi pada VirtualBox didiagnosis melalui service Plymouth dan log driver grafis.
- Pengguna melaporkan animasi muncul saat mengaktifkan UEFI dan menambahkan parameter Plymouth secara manual pada R4. Screenshot tampilan boot aktual tidak terdapat di ZIP sumber ini.
- R5 memuat parameter plymouth.use-simpledrm=1 secara permanen pada entri Normal Boot tanpa parameter debug. Screenshot menunjukkan build dan validasi ISO R5 berhasil.
- Metadata BIOS/UEFI tidak membuktikan pengujian aktual kedua mode firmware. Animasi Legacy BIOS belum terverifikasi.
- Belum tersedia bukti screenshot animasi aktual maupun pemeriksaan sistem Live pada R5. Untuk melengkapi dokumentasi, tambahkan 09-r5-final-live-boot-animation.png (boot UEFI, tanpa edit GRUB) dan 10-r5-final-live-system-verification.png (terminal setelah desktop dimuat).

Screenshot asli dipertahankan tanpa mengubah isi gambar. File ISO tidak dimasukkan ke repository ini.

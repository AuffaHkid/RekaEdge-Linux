# 04 — Pengujian dan Evaluasi RekaEdge Linux 1.0

Dokumentasi pengujian proyek remastering Ubuntu 24.04 LTS untuk IoT dan Edge Computing. Bukti dikurasi dari tangkapan layar asli dan diberi nama sesuai isi. R2 adalah revisi yang digunakan untuk pengujian fungsi aplikasi dan first boot; R3 adalah revisi final yang memuat tambahan parameter boot kernel.

## Daftar bukti

| No. | Screenshot | Hasil yang ditunjukkan |
| --- | --- | --- |
| 01 | [01-r1-deteksi-paket-bermasalah.png](01-r1-deteksi-paket-bermasalah.png) | ISO awal: rekaedge-info menandai tujuh paket sebagai MISSING (indikasi database paket bermasalah, bukan bukti semua executable hilang). |
| 02 | [02-r1-audit-dpkg-bermasalah.png](02-r1-audit-dpkg-bermasalah.png) | ISO awal: audit dpkg menunjukkan file daftar paket yang hilang. |
| 03 | [03-r2-perbaikan-database-paket.png](03-r2-perbaikan-database-paket.png) | Builder: penyelarasan versi libc, audit dpkg, dan dependency check pada staged repair. |
| 04 | [04-r2-validasi-iso.png](04-r2-validasi-iso.png) | Builder: validasi checksum, GRUB, dan ketersediaan lapisan SquashFS ISO R2. |
| 05 | [05-r2-live-desktop-wallpaper.png](05-r2-live-desktop-wallpaper.png) | Live boot R2 berhasil mencapai desktop dengan wallpaper kustom bertema Arduino. |
| 06 | [06-r2-menu-aplikasi.png](06-r2-menu-aplikasi.png) | Menu GNOME pada live session menampilkan aplikasi bawaan. |
| 07 | [07-r2-identitas-dan-audit-paket.png](07-r2-identitas-dan-audit-paket.png) | Identitas /etc/os-release, audit dpkg tanpa keluaran, dan apt-get check selesai tanpa error. |
| 08 | [08-r2-arduino-kompilasi-blink.png](08-r2-arduino-kompilasi-blink.png) | Arduino IDE 1.8.19 berhasil mengompilasi Blink untuk Arduino Uno; unggah ke board fisik tidak diperlihatkan. |
| 09 | [09-r2-mosquitto-broker.png](09-r2-mosquitto-broker.png) | Broker Mosquitto lokal pada port 18883 menerima dan meneruskan pesan MQTT. |
| 10 | [10-r2-mqtt-pesan-diterima.png](10-r2-mqtt-pesan-diterima.png) | Subscriber menerima pesan RekaEdge Iot OK setelah koreksi hostname. |
| 11 | [11-r2-wireshark-capture-icmp.png](11-r2-wireshark-capture-icmp.png) | Capture pada loopback dan ping lokal: empat paket diterima, 0% packet loss. |
| 12 | [12-r2-geany-eksekusi-python.png](12-r2-geany-eksekusi-python.png) | Geany mengedit test.py dan terminal berhasil menjalankan program Python. |
| 13 | [13-r2-minicom-konfigurasi-serial.png](13-r2-minicom-konfigurasi-serial.png) | Menu konfigurasi Minicom tampil (115200 8N1); komunikasi serial nyata belum terlihat. |
| 14 | [14-r2-sqlite-query-sensor.png](14-r2-sqlite-query-sensor.png) | DB Browser for SQLite menjalankan CREATE, INSERT, dan SELECT terhadap data contoh sensor tanpa error. |
| 15 | [15-r2-gnuplot-visualisasi.png](15-r2-gnuplot-visualisasi.png) | Gnuplot 6.0 menampilkan grafik uji sin(x); ini bukan data sensor nyata. |
| 16 | [16-r2-firstboot-dan-workspace-iot.png](16-r2-firstboot-dan-workspace-iot.png) | rekaedge-firstboot.service berstatus 0/SUCCESS; struktur ~/IoT dan subdirektorinya tersedia. |
| 17 | [17-r2-contoh-program-sensor-mqtt.png](17-r2-contoh-program-sensor-mqtt.png) | Isi sensor.py memperlihatkan simulasi suhu dan kelembapan serta publikasi MQTT ke rekaedge/sensor; keberhasilan menjalankan contoh ini tidak ditunjukkan. |
| 18 | [18-r2-apt-mirror-herza.png](18-r2-apt-mirror-herza.png) | APT mengambil indeks dari mirror.herza.id dan menyelesaikan pembacaan daftar paket. |
| 19 | [19-perbandingan-paket-original-dan-rekaedge.png](19-perbandingan-paket-original-dan-rekaedge.png) | Builder: perbandingan 1.823 paket asli dan 1.981 paket RekaEdge, 225 ditambahkan dan 67 dihapus menurut hasil perbandingan; bagian kiri tangkapan layar sedikit terpotong. |
| 20 | [20-r3-final-iso-checksum-dan-grub.png](20-r3-final-iso-checksum-dan-grub.png) | Builder: metadata boot BIOS dan UEFI terdeteksi, checksum internal dan SHA256 lulus, serta dua parameter kernel ada di GRUB. |
| 21 | [21-r3-kendala-boot-lambat.png](21-r3-kendala-boot-lambat.png) | Catatan kendala: tampilan log kernel saat boot berlangsung lama di VM; tidak menunjukkan kernel panic atau benchmark waktu boot. |
| 22 | [22-r3-final-live-boot-dan-parameter-kernel.png](22-r3-final-live-boot-dan-parameter-kernel.png) | Live boot R3 dalam safe graphics: autosuspend bernilai -1, printk.time bernilai Y, dan rekaedge-info menampilkan tujuh aplikasi OK. |

## Ringkasan evaluasi

- **Boot:** R2 berhasil masuk ke desktop Live VM. R3 juga berhasil boot dalam safe graphics. Pemeriksaan metadata ISO menunjukkan entri BIOS dan UEFI; itu tidak sama dengan pengujian boot aktual pada kedua mode.
- **Kernel:** usbcore.autosuspend=-1 dan printk.time=1 terverifikasi aktif pada R3. Parameter pertama menonaktifkan autosuspend USB secara default, parameter kedua menampilkan waktu pada pesan kernel.
- **Paket:** database paket diperbaiki, audit dan pemeriksaan dependensi R2 selesai tanpa error. Hasil perbandingan paket yang dilaporkan adalah 225 paket tambahan dan 67 paket terhapus.
- **Aplikasi:** tujuh paket utama terdeteksi; screenshot R2 masing-masing menunjukkan kompilasi, komunikasi MQTT lokal, capture ICMP, eksekusi Python, konfigurasi serial, operasi SQL, dan visualisasi grafik.
- **Otomatisasi:** first boot R2 selesai dengan status sukses, dan workspace ~/IoT beserta contoh program sensor tersedia.
- **Batas pengujian:** bukti ini tidak menunjukkan instalasi permanen, boot dari USB fisik, transfer serial fisik, unggah sketch ke Arduino fisik, ataupun hasil eksekusi langsung sensor.py. Tidak ada benchmark CPU/RAM/waktu boot yang terukur. Pengujian fungsi R2 tidak diklaim sebagai pengujian ulang seluruh aplikasi pada R3. Kendala boot yang lama dicatat sebagai observasi pada VM, bukan hasil benchmark.

ISO final RekaEdge-Linux-1.0-amd64-r3.iso tidak disertakan di folder bukti ini. Screenshot tidak diedit; beberapa masih memperlihatkan typo, pesan lama, atau kendala yang kemudian diperbaiki.

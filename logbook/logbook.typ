#set page(
  paper: "a4",
  margin: (top: 4cm, left: 4cm, bottom: 3cm, right: 3cm),
  numbering: "1",
)

#set text(
  font: "Times New Roman",
  size: 12pt,
  lang: "id",
)

#set par(
  justify: true,
  leading: 1.0em,
  spacing: 0.65em,
)

// Di dalam tabel tetap 1 spasi agar rapi
#show table: set par(
  justify: false,
  leading: 0.65em,
)

#set list(
  spacing: 0.45em,
)

// Judul
#align(center)[
  #set par(leading: 0.45em)
  #text(size: 14pt, weight: "bold")[LOGBOOK MINGGUAN MAGANG INDUSTRI] \
  #text(size: 14pt, weight: "bold")[PROGRAM STUDI TEKNOLOGI REKAYASA KOMPUTER] \
  #text(size: 14pt, weight: "bold")[TAHUN AKADEMIK 2026/2027]
]

#v(1.6em)

// Identitas Mahasiswa
#grid(
  columns: (3.8cm, 0.4cm, 1fr),
  row-gutter: 0.5em,
  [Nama Mahasiswa], [:], [Adnan Bima Adhi Nugraha],
  [NIM], [:], [4.33.23.2.03],
  [Tempat Magang], [:], [CV Nore Inovasi],
  [Bidang], [:], [Backend Developer],
)

#v(1em)

// Tabel Logbook
#table(
  columns: (1.1cm, 4.6cm, 1fr),
  inset: (x: 6pt, y: 5pt),
  align: (center, left, left),
  stroke: 0.5pt + black,

  table.header([*No*], [#align(center)[*Tanggal*]], [#align(center)[*Aktivitas*]]),

  [1],
  [3 Agustus 2026],
  [
    - Onboarding
  ],

  [2],
  [4 - 7 Agustus 2026],
  [
    - Pengerjaan task awal membuat sistem toko online sederhana desain menggunakan Laravel 6
    - Adaptasi isi Sistem Operasional CV Nore Inovasi beserta codebase Laravel nya
    - Weekly report dengan pembimbing magang
    - Menambahkan notifikasi yang tidak hadir di kantor
  ],

  [3],
  [10 - 14 Agustus 2026],
  [
    - Penambahan scrol untuk subtask di patchlist dan perbaikan bug
    - Penambahan notifikasi jika karyawan belum absen ketika ingin membuat izin keluar
    - Perbaikan bug modal tambah patchlist untuk tampilan tablet dan hp
    - Meeting bulanan CV Nore Inovasi
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [4],
  [17 – 21 Agustus 2026],
  [
    - Perbaikan bug tampilan saat scroll sidebar pada Sistem Operasional
    - Penambahan kolom divisi dan jabatan pada halaman gaji bulanan
    - Menambahkan auto kalkulasi pada tenor di halaman pinjaman
    - Penambahan notif jatuh tempo 1 bulan kedepan di halaman data proyek
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [5],
  [24 – 28 Agustus 2026],
  [
    - Menambahkan fitur upload foto saat mengajukan cuti tambahan
    - Perbaikan UI Bug pada controller (seperti pembuatan data duplikat) dan tampilan (seperti pemisah ribuan)
    - Melakukan penyesuaian data master kategori dari Main Categories dan Sub Categories menjadi Main Categories, Sub Categories, dan Categories pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [6],
  [31 Agustus – 4 September 2026],
  [
    - Penyesuaian pada dashboard, notif check daily dan point discord
    - Mencegah anggota duplikat dalam filter daftar patch dan bagan Gantt
    - Membuat API ulasan per product pada Sistem Yuapp
    - Menambahkan kolom source di halaman customer pada Sistem Yuapp Admin
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [7],
  [7 – 11 September 2026],
  [
    - Mengatur logic di project statistic, menyesuaikan tampilan quick create dan logic notif board proyek
    - Menambahkan variabel productid di api ulasan, dan penyesuaian excel report pada Sistem Yuapp
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [8],
  [14 – 18 September 2026],
  [
    - Menyesuaikan tampilan monitor on progress
    - Implementasi perubahan alur fitur pengajuan cuti karyawan pada Sistem OP Operasional CV Nore Inovasi
    - Menambahkan kolom berat dan cbm di edit order pada Sistem Yuapp
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [9],
  [21 – 25 September 2026],
  [
    - Meeting Handover dengan CTO pada Sistem OP Operasional CV Nore Inovasi
    - Implementasi perubahan alur fitur pengajuan cuti karyawan pada Sistem Operasional CV Nore Inovasi
    - Perbaikan bug di halaman COA log dan penambahan titik di nominal rupiah pada Sistem Operasional CV Nore Inovasi
    - Penyesuaian Role khusus HRD. jika mengajukan cuti, verifikator 2 nya Direksi pada Sistem Operasional CV Nore Inovasi
    - Membuat halaman tampilan data wishlist pelanggan di role admin pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [10],
  [28 September - 2 Oktober 2026],
  [
    - Memperbaiki bug tampilan, notifikasi discord
    - Menambahkan api barang sudah di wishlist di detail produk pada Sistem Yuapp
    - Masterclass (presentasi mandiri dengan topik bebas)
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [11],
  [5 - 9 Oktober 2026],
  [
    - Memperbaiki bug tampilan dan membuat kolom tampilan untuk persenan task di patchlist pada Sistem Operasional CV Nore Inovasi
    - Membuat fitur chat wa template pada Sistem Yuapp
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [12],
  [12 – 16 Oktober 2026],
  [
    - Technical Meeting fitur kategori Other pada Sistem Manajemen Gudang MMB
    - Penyesuaian integrasi modul CRM di bagian reminder follow up pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Membuat fitur chat wa template pada Sistem Yuapp
    - Penambahan Fitur Print Voucher Penerimaan pada modul pengeluaran Operasional CV Nore Inovasi
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [13],
  [19 – 23 Oktober 2026],
  [
    - Otomatis mengisi kolom kurir domestik di halaman edit order pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Penyesuaian Receiving Other dengan Default Status Pending pada Sistem Manajemen Gudang MMB
    - Monitoring Stok Other Berdasarkan Quantity dan Status Pada Sistem Manajemen Gudang MMB
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [14],
  [26 – 30 Oktober 2026],
  [
    - Penambahan progress dev dan progress test di patchlist klien pada Sistem Operasional CV Nore Inovasi
    - Auto select kategori utama dan sub kategori pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Menambahkan input baru di edit order buat input harga rupiah di 1688 pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [15],
  [2 – 6 November 2026],
  [
    - Penambahan Menu Kategori Layanan Client Aktif pada Sistem Operasional CV Nore Inovasi
    - Penambahan format file upload lampiran patchlist pada Sistem Operasional CV Nore Inovasi
    - Menambahkan input gambar dan penyesuaian response di API /submit-do-impraboards/{id} pada Sistem Managemen Gudang MMB
    - Menambahkan input harga rupiah di 1688 pada edit order pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Research scheduler queue di Windows OS Sistem Yuapp PT Yuapp Commerce Indonesia
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [16],
  [9 – 13 November 2026],
  [
    - Menampilkan Point pada halaman monitor point Sistem Operasional CV Nore Inovasi
    - Tambah data keranjang customer untuk Admin pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Ganti parameter dari costumer_id ke user_id di halaman wishlist pada Sistem Yuapp PT Yuapp Commerce Indonesia
    - Research scheduler queue di Windows OS
    - Meeting bulanan CV Nore Inovasi
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [17],
  [16 – 20 November 2026],
  [
    - Pengelompokan per halaman di halaman kategori layanan berdasarkan unit bisnis pada Sistem Operasional CV Nore Inovasi
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [18],
  //sampe sini (belum diubah)
  [23 – 27 November 2026],
  [
    - Penyesuaian template chat pada Keranjang Admin agar dapat mengambil template di Master Data pada Sistem Yuapp
    - Penyesuaian pilihan Source Customer pada Sistem Yuapp
    - Penambahan Informasi Jumlah Proyek Maintenance dan Development pada Kategori Layanan pada Sistem Operasional CV Nore Inovasi
    - Penambahan Informasi Total Poin dan Tanggal Mulai Proyek pada Project Timeline pada Sistem Operasional CV Nore Inovasi
    - Otomatisasi Update Masa Berlaku Berdasarkan Jenis Periode pada Sistem Operasional CV Nore Inovasi
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [19],
  [30 November – 4 Desember 2026],
  [
    - Penyesuaian Data Customer dan Tampilan Tabel agar informasi tidak terpotong pada Sistem Yuapp
    - Penyesuaian Filter Proyek agar Hanya Menampilkan Proyek Client dan Mengecualikan Proyek Internal pada Sistem Operasional CV Nore Inovasi
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [20],
  [7 – 11 Desember 2026],
  [
    - Merapikan tampilan pada halaman Penilaian Karyawan pada Sistem Operasional CV Nore Inovasi
    - Membuat fitur Penilaian Karyawan pada Sistem Operasional CV Nore Inovasi
    - Penambahan Tampilan Konten Plan Menjadi Kanban Board pada Sistem Operasional CV Nore Inovasi
    - Membuat seeder cek sinkronisasi status tracking order Yuapp dengan SiCepat pada Sistem Yuapp
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [21],
  [14 – 18 Desember 2026],
  [
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [22],
  [21 – 25 Desember 2026],
  [
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [23],
  [28 – 30 Desember 2026],
  [
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
  ],

  [24],
  [31 Desember 2026],
  [
    - Meeting mingguan dengan tim Backend CV Nore Inovasi
    - Offboarding
  ],
)



#v(1.5em)

// Tanda Tangan
#align(left)[
  Semarang, 31 Desember 2026 \
  Pembimbing Industri
  #v(4em)
  Jefri H. Sitorus S.Kom
]

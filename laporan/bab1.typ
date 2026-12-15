// =========================================================================
// BAB I PENDAHULUAN
// =========================================================================

#import "data.typ": data

= PENDAHULUAN

== Latar Belakang
Perkembangan teknologi digital telah mendorong perusahaan untuk terus mengoptimalkan infrastruktur sistem informasi guna meningkatkan efisiensi operasional dan kualitas layanan. Dalam ekosistem pengembangan perangkat lunak modern, keandalan sebuah aplikasi sangat bergantung pada arsitektur sistem di balik layar (back-end). Bagian back-end memegang peranan krusial dalam pengelolaan basis data relasional, pemrosesan logika bisnis (business logic), keamanan autentikasi, integrasi layanan pihak ketiga, serta penyediaan Application Programming Interface (API) untuk menghubungkan aplikasi web maupun mobile.

Pada praktiknya di industri teknologi informasi, pengembangan perangkat lunak tidak selalu dimulai dari nol (from scratch), melainkan sering berfokus pada pemeliharaan, peningkatan performa, dan penambahan fitur pada sistem yang sudah berjalan (existing system). Tantangan utama dalam melanjutkan pengembangan sistem berskala besar meliputi pemahaman terhadap struktur basis data yang kompleks, kepatuhan terhadap konvensi arsitektur internal perusahaan, penanganan bug (debugging), serta memastikan penambahan fitur baru tidak mengganggu stabilitas modul yang telah beroperasi.

CV. Nore Inovasi merupakan perusahaan yang bergerak di bidang teknologi informasi dan pengembangan perangkat lunak yang mengelola berbagai sistem informasi untuk kebutuhan internal maupun klien di beragam sektor bisnis. Produk dan sistem yang dikelola mencakup sistem manajemen proyek dan operasional internal (OP Ticketing), platform edukasi dan olimpiade daring (Braindicator / Olimpiadeku), sistem operasional gudang dan manufaktur (MMB Backend), hingga platform e-commerce dan logistik kargo (Yuapp Backend).

Selama melaksanakan program magang di CV. Nore Inovasi, penulis ditempatkan pada posisi Back-End Developer dengan fokus tanggung jawab melanjutkan pengembangan serta memelihara sistem web dan REST API pada keempat proyek berbasis framework Laravel tersebut. Kegiatan yang dilakukan meliputi penyesuaian skema basis data melalui migration, pengembangan fitur logika bisnis pada sisi server, pemeliharaan modul pengelolaan data, integrasi API, serta perbaikan galat sesuai standar dan konvensi kode perusahaan.

Laporan magang ini disusun untuk mendokumentasikan proses pemeliharaan, pengembangan fitur, serta penerapan standar rekayasa perangkat lunak pada sisi back-end selama kegiatan magang di CV. Nore Inovasi. Diharapkan laporan ini dapat memberikan gambaran komprehensif mengenai kontribusi teknis penulis dalam mengelola dan mengembangkan sistem informasi berbasis framework di lingkungan industri.

== Ruang Lingkup
Ruang lingkup laporan magang di CV. Nore Inovasi meliputi berbagai aktivitas teknis yang berfokus pada pemeliharaan, optimalisasi, dan pengembangan fitur lanjutan pada sisi back-end aplikasi web dan REST API yang sudah berjalan. Kegiatan ini dilakukan untuk mendukung kelancaran operasional internal perusahaan maupun pemenuhan kebutuhan bisnis klien pada empat sistem utama, yaitu OP Ticketing, Braindicator Admin, MMB Backend, dan Yuapp Backend.

Secara spesifik, ruang lingkup pekerjaan yang dibahas dalam laporan ini mencakup:

- *Pengembangan dan Pemeliharaan Fitur (Feature Enhancement & Maintenance):* Melanjutkan pengembangan modul yang sudah ada, menambahkan fungsionalitas baru pada sisi server, serta memperbaiki kendala teknis (bug fixing) berdasarkan kebutuhan proyek.
- *Pengelolaan Skema dan Integritas Basis Data:* Melakukan perubahan struktur basis data secara bertahap menggunakan database migration, menerapkan pola soft delete, serta menjaga relasi data pada level aplikasi sesuai konvensi penamaan tabel master (M\_) dan transaksi (T\_) perusahaan.
- *Pengembangan dan Integrasi REST API:* Menyusun maupun memperbarui endpoint API berbasis autentikasi OAuth2 (Laravel Passport) untuk mendukung kebutuhan aplikasi mobile dan integrasi layanan eksternal.
- *Pembuatan Laporan dan Dokumen Otomatis:* Mengembangkan fungsi ekspor dan pencetakan dokumen (seperti format PDF dan Excel) guna mendukung kebutuhan administrasi dan pelaporan pengguna.

== Tujuan
Tujuan dari penulisan laporan ini adalah untuk mendokumentasikan serta menjelaskan pelaksanaan kegiatan magang dan ruang lingkup kerja di CV. Nore Inovasi. Adapun kegiatan magang ini bertujuan untuk:

1. Memenuhi salah satu syarat dalam penyusunan Tugas Akhir.
2. Menjalin serta memperkuat hubungan kemitraan antara lembaga pendidikan dan dunia industri, khususnya dengan CV. Nore Inovasi.
3. Menambah wawasan serta mengimplementasikan ilmu pengetahuan di bidang teknologi informasi, khususnya dalam pemeliharaan dan pengembangan sistem back-end pada lingkungan industri.
4. Memperoleh pengalaman kerja nyata dalam menangani basis kode berskala besar (multi-project) sebagai bekal sebelum memasuki dunia profesional.

== Batasan Pembahasan
Agar pembahasan dalam Laporan Magang ini tersusun secara sistematis, terarah, dan sesuai dengan tujuan pelaksanaan kegiatan magang, diperlukan adanya batasan permasalahan. Adapun batasan pembahasan dalam laporan ini meliputi hal-hal sebagai berikut:

1. Pembahasan difokuskan pada pelaksanaan kegiatan magang di CV. Nore Inovasi pada divisi Back-End Development, dengan objek kajian utama berupa pemeliharaan dan pengembangan lanjutan pada sistem berbasis web dan REST API yang telah ada (bukan perancangan sistem baru dari awal).
2. Objek proyek yang menjadi ruang lingkup pembahasan dibatasi pada empat repositori sistem milik perusahaan dan klien, yaitu OP Ticketing (sistem internal project management, HR, dan keuangan), Braindicator Admin (platform olimpiade daring), MMB Backend (sistem operasional gudang dan quality control), serta Yuapp Backend (platform e-commerce dan logistik).
3. Pengembangan teknis dibatasi pada arsitektur monolit Model-View-Controller (MVC) menggunakan bahasa pemrograman PHP (versi 7.3 hingga 8.2) dan framework Laravel (versi 6 dan versi 8), serta sistem manajemen basis data MySQL / MariaDB.
4. Implementasi pada lapisan basis data dan kode mengikuti konvensi standar CV. Nore Inovasi, meliputi penggunaan Laravel Passport untuk autentikasi API, penerapan soft delete pada model, pengelolaan relasi tanpa foreign key constraint di tingkat basis data, serta penggunaan Yajra DataTables pada antarmuka admin.
5. Perangkat lunak pendukung pengembangan (development environment) yang digunakan mencakup code editor, lingkungan server lokal dan kontainer (Docker / server lokal), Swagger / Postman untuk pengujian dan dokumentasi API, serta Git sebagai sistem kontrol versi.
6. Pengujian hasil pengembangan dibatasi pada pengujian fungsionalitas (functional testing) pada lingkungan pengembangan (development/staging) untuk memastikan kesesuaian alur logika bisnis dan keluaran API, tanpa mencakup konfigurasi infrastruktur peladen produksi (production deployment) secara penuh.

== Manfaat
Adapun manfaat yang diperoleh dari pelaksanaan kegiatan magang ini meliputi:

=== Bagi Mahasiswa
Manfaat yang diperoleh dari pelaksanaan kegiatan magang ini bagi mahasiswa meliputi:

1. Memahami penerapan teori rekayasa perangkat lunak dan pemrograman yang telah dipelajari selama perkuliahan serta melihat relevansinya secara langsung di dunia kerja.
2. Membandingkan konsep akademis dengan praktik nyata di industri, khususnya dalam pemeliharaan dan pengembangan sistem back-end berskala besar.
3. Mengukur kemampuan teknis diri serta memperoleh pengalaman dan keterampilan baru dalam pengelolaan basis data, pengembangan REST API, dan standar arsitektur kode perusahaan untuk mendukung kesiapan kerja.

=== Bagi #data.tempat_magang
Melalui kegiatan magang ini, CV. Nore Inovasi memperoleh dukungan sumber daya manusia dalam proses pemeliharaan dan pengembangan fitur pada sistem internal maupun aplikasi klien perusahaan. Selain itu, perusahaan dapat menilai kualitas kompetensi mahasiswa #data.institusi serta memberikan masukan terkait standar teknis yang dibutuhkan industri, sehingga turut berkontribusi dalam mencetak calon tenaga profesional di bidang teknologi informasi yang siap kerja.

=== Bagi #data.institusi
Manfaat yang diperoleh dari pelaksanaan kegiatan magang ini bagi #data.institusi meliputi:

1. Mengenalkan #data.institusi kepada dunia industri agar dapat berperan lebih luas dalam kolaborasi pengembangan teknologi informasi.
2. Mempercepat terjalinnya serta mempererat kerja sama berkelanjutan antara CV. Nore Inovasi dan #data.institusi.
3. Memberikan kesempatan bagi institusi pendidikan untuk mengevaluasi dan memperkuat relevansi kurikulum dengan kebutuhan praktis industri perangkat lunak saat ini.

== Sistematika Pembahasan
Dalam penyusunan Laporan Magang ini, penulis menggunakan sistematika penulisan sebagai berikut:

*BAB I : PENDAHULUAN* \
Bab ini memuat uraian mengenai latar belakang pelaksanaan kegiatan magang sebagai Back-End Developer di CV. Nore Inovasi, ruang lingkup dan batasan pembahasan, tujuan serta manfaat kegiatan magang bagi mahasiswa, perusahaan, dan institusi pendidikan, serta sistematika pembahasan sebagai landasan dalam penyusunan laporan magang.

*BAB II : GAMBARAN UMUM PERUSAHAAN* \
Bab ini membahas gambaran umum CV. Nore Inovasi yang meliputi profil perusahaan, struktur organisasi, bidang layanan dan produk digital yang dikembangkan, standar konvensi pengembangan perangkat lunak perusahaan, serta lokasi perusahaan sebagai tempat pelaksanaan kegiatan magang.

*BAB III : HASIL PELAKSANAAN MAGANG* \
Bab ini menjelaskan seluruh rangkaian kegiatan teknis yang dilaksanakan selama magang berlangsung, meliputi penjabaran tugas dan proyek yang dikerjakan, dasar teori serta tech stack yang mendukung (framework Laravel, basis data relasional, dan REST API), alur pemeliharaan serta pengembangan fitur pada sisi back-end, implementasi penyesuaian skema basis data dan logika bisnis, hingga hasil pengujian fungsional sistem yang telah dikembangkan.

*BAB IV : PENUTUP* \
Bab ini berisi kesimpulan yang diperoleh dari pelaksanaan kegiatan magang di CV. Nore Inovasi serta saran yang dapat disampaikan sebagai bahan evaluasi dan pengembangan sistem maupun pelaksanaan magang di masa mendatang.

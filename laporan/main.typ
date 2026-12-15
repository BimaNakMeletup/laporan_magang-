// =========================================================================
// KONFIGURASI GLOBAL & STYLING DOKUMEN (POLINES)
// =========================================================================

#import "data.typ": data
#import "tanda_tangan.typ": halaman_pengesahan

// Pengaturan Kertas A4 & Margin Standar Laporan (4-4-3-3 cm)
#set page(
  paper: "a4",
  margin: (top: 4cm, left: 4cm, bottom: 3cm, right: 3cm),
)

// Pengaturan Font (Times New Roman 12pt) & Spasi Baris
#set text(
  font: "Times New Roman",
  size: 12pt,
  lang: "id",
)

#set par(
  justify: true,
  leading: 1.15em,
  first-line-indent: 1.25cm,
  spacing: 1.3em,
)

// Helper agar paragraf pertama setelah heading tetap menjorok
#show heading: it => {
  it
  par(text(size: 0pt, ""))
  v(-1.3em)
}

// Styling Heading Bab & Sub-bab
#set heading(numbering: "1.1")

#show heading.where(level: 1): it => {
  counter(figure.where(kind: image)).update(0)
  pagebreak(weak: true)
  set align(center)
  set text(size: 14pt, weight: "bold")
  block(below: 1.5em)[
    BAB #numbering("I", ..counter(heading).get()) \
    #upper(it.body)
  ]
}

#show heading.where(level: 2): it => {
  set align(left)
  set text(size: 12pt, weight: "bold")
  block(above: 1.4em, below: 0.8em)[
    #counter(heading).display() #h(0.5em) #it.body
  ]
}

#show heading.where(level: 3): it => {
  set align(left)
  set text(size: 12pt, weight: "bold")
  block(above: 1.2em, below: 0.6em)[
    #counter(heading).display() #h(0.5em) #it.body
  ]
}

// Styling Caption Gambar (Format: Gambar 2. 1 Keterangan)
#set figure(gap: 0.8em)
#show figure.caption: it => {
  set text(size: 11pt, weight: "bold")
  let bab = counter(heading).get().first()
  let fig_num = counter(figure.where(kind: image)).display()
  [Gambar #bab. #fig_num #h(0.3em) #it.body]
}

// =========================================================================
// HALAMAN SAMPUL (COVER) - Tanpa Nomor Halaman
// =========================================================================
#page(numbering: none)[
  #set align(center)
  #set par(first-line-indent: 0pt)

  #text(size: 14pt, weight: "bold")[LAPORAN MAGANG]

  #v(1.2em)
  #text(size: 14pt, weight: "bold")[#data.judul]

  #v(3em)
  // Ganti dengan #image("assets/logo-polines.png", width: 4.5cm) jika gambar sudah ada
  #rect(width: 4.5cm, height: 4.5cm, stroke: 1pt)[#align(center + horizon)[Logo Polines]]

  #v(3em)
  #text(size: 12pt)[Disusun Oleh :] \
  #v(0.3em)
  #text(size: 12pt, weight: "bold")[#data.nama] \
  #text(size: 12pt, weight: "bold")[NIM #data.nim]

  #v(1fr)
  #text(size: 12pt, weight: "bold")[
    #data.prodi \
    #data.jurusan \
    #data.institusi \
    #data.tahun
  ]
]

// =========================================================================
// BAGIAN AWAL (Penomoran Romawi Kecil: ii, iii, iv, dst.)
// =========================================================================
#set page(
  numbering: "i",
  footer: context [
    #set align(center)
    #text(size: 11pt)[#counter(page).display("i")]
  ],
)
#counter(page).update(2)

// --- HALAMAN PENGESAHAN INDUSTRI (ii) ---
#page[
  #halaman_pengesahan(
    "HALAMAN PENGESAHAN INDUSTRI",
    data.tanggal_pengesahan_industri,
    penyusun: (nama: data.nama, keterangan: "NIM " + data.nim),
    kiri: (label: [CEO #data.tempat_magang,], orang: (nama: data.ceo)),
    kanan: (label: [Pembimbing Lapangan,], orang: (nama: data.pembimbing_lapangan)),
  )
]

// --- HALAMAN PENGESAHAN INSTITUSI (iii) ---
#page[
  #halaman_pengesahan(
    "HALAMAN PENGESAHAN INSTITUSI",
    data.tanggal_pengesahan_institusi,
    penyusun: (nama: data.nama, keterangan: "NIM " + data.nim, peran: [Penyusun]),
    kiri: (
      label: [Koordinator Program Studi Teknik Informatika,],
      orang: (nama: data.kaprodi, nip: data.nip_kaprodi),
    ),
    kanan: (
      label: [Dosen Pembimbing,],
      orang: (nama: data.dosbing, nip: data.nip_dosbing),
    ),
  )
]

// --- KATA PENGANTAR (iv) ---
#page[
  #align(center)[#text(size: 14pt, weight: "bold")[KATA PENGANTAR]]
  #v(1.2em)

  Puji syukur penulis panjatkan ke hadirat Allah SWT atas rahmat dan hidayah-Nya sehingga kegiatan Magang di #data.tempat_magang serta penyusunan Laporan Magang ini dapat diselesaikan dengan baik. Selama proses tersebut, penulis memperoleh banyak pengalaman dan pembelajaran berharga.

  Tersusunnya laporan ini tidak terlepas dari bantuan dan dukungan berbagai pihak. Untuk itu, penulis dengan hormat menyampaikan ucapan terima kasih kepada:

  #set enum(indent: 0.5cm, body-indent: 0.5cm)
  1. Allah SWT atas segala nikmat dan kemudahan-Nya.
  2. Kedua orang tua dan keluarga atas doa dan dukungannya.
  3. Bapak #data.direktur, selaku Direktur #data.institusi.
  4. Bapak #data.kajur, selaku Ketua Jurusan Teknik Elektro.
  5. Ibu #data.kaprodi, selaku Ketua Program Studi Teknik Informatika.
  6. Bapak #data.dosbing, selaku dosen pembimbing Magang.
  7. Manajemen, staf, dan karyawan #data.tempat_magang atas kesempatan dan dukungan yang diberikan.
  8. Ibu #data.pembimbing_lapangan, selaku pembimbing dari #data.tempat_magang.
  9. Seluruh pihak yang telah membantu selama proses magang.

  Penulis berharap laporan ini dapat memberikan manfaat bagi penulis sendiri, pihak kampus, serta perusahaan tempat magang. Semoga segala bentuk bantuan dan kebaikan yang telah diberikan mendapat balasan yang setimpal dari Allah SWT.

  #v(1.5em)
  #align(right)[
    Semarang, 31 Desember 2025 \
    #v(2.5em)
    Penulis
  ]
]

// --- DAFTAR ISI, DAFTAR GAMBAR, DAFTAR LAMPIRAN ---
// Catatan: judul outline dibuat sebagai teks biasa (bukan heading),
// agar tidak terpicu show rule heading level 1 yang menambahkan "BAB N"
// sekaligus memicu pagebreak yang menghasilkan halaman kosong.
#page[
  #set par(first-line-indent: 0pt)
  #align(center)[#text(size: 14pt, weight: "bold")[DAFTAR ISI]]
  #v(1.5em)
  #show outline.entry: it => {
    if it.level == 1 {
      let loc = it.element.location()
      let prefix = context [BAB #numbering("I", ..counter(heading).at(loc))]
      link(loc, it.indented(prefix, it.inner()))
    } else {
      link(it.element.location(), it.indented(it.prefix(), it.inner()))
    }
  }
  #outline(indent: auto, title: none)
]

#page[
  #set par(first-line-indent: 0pt)
  #align(center)[#text(size: 14pt, weight: "bold")[DAFTAR GAMBAR]]
  #v(1.5em)
  #show outline.entry: it => {
    let loc = it.element.location()
    let prefix = context {
      let bab = counter(heading).at(loc).first()
      let nomor = counter(figure.where(kind: image)).at(loc).first()
      [Gambar #bab. #nomor]
    }
    link(loc, it.indented(prefix, it.inner()))
  }
  #outline(target: figure.where(kind: image), title: none)
]

#page[
  #set par(first-line-indent: 0pt)
  #align(center)[#text(size: 14pt, weight: "bold")[DAFTAR LAMPIRAN]]
  #v(1.5em)
  #table(
    columns: (3cm, 1fr),
    stroke: none,
    inset: (x: 0pt, y: 6pt),
    [Lampiran 1], [Sertifikat Magang],
    [Lampiran 2], [Penilaian Magang dari Industri],
    [Lampiran 3], [Logbook Activity],
    [Lampiran 4], [Dokumentasi Magang],
    [Lampiran 5], [Berita Acara Seminar Magang],
    [Lampiran 6], [Dokumentasi Seminar Magang],
  )
]

// =========================================================================
// ISI UTAMA LAPORAN (Penomoran Angka Arab: 1, 2, 3, dst.)
// =========================================================================
#set page(
  numbering: "1",
  header: context [
    #let is_chapter_start = query(heading.where(level: 1)).any(h => h.location().page() == here().page())
    #if not is_chapter_start [
      #align(right)[#text(size: 11pt)[#counter(page).display("1")]]
    ]
  ],
  footer: context [
    #let is_chapter_start = query(heading.where(level: 1)).any(h => h.location().page() == here().page())
    #if is_chapter_start [
      #align(center)[#text(size: 11pt)[#counter(page).display("1")]]
    ]
  ],
)
#counter(page).update(1)

// =========================================================================
// ISI UTAMA LAPORAN -> satu file per bab
// =========================================================================
// Bab I   : bab1.typ
// Bab II  : bab2.typ
// Bab III : bab3.typ
// Bab IV  : bab4.typ
// Edit file bab yang dituju, lalu compile ulang main.typ.
#set enum(numbering: "1.", indent: 0.5cm, body-indent: 0.5cm)
#set list(indent: 0.5cm, body-indent: 0.5cm)

#include "bab1.typ"
#include "bab2.typ"
#include "bab3.typ"
#include "bab4.typ"

// =========================================================================
// DAFTAR PUSTAKA (Format Manual tanpa perlu file refs.bib)
// =========================================================================
#pagebreak()
#set par(first-line-indent: 0pt, hanging-indent: 1.25cm)
#align(center)[#text(size: 14pt, weight: "bold")[DAFTAR PUSTAKA]]
#v(1.2em)

Al-Harbi, S. O. A. (2025). Artificial Intelligence and the Evolution of Content Creation on Social Media Platforms. _Humanities and Social Sciences Research Journal_, 13(1), 14–19.

IBM. (2024). _What is Generative AI?_ IBM. https://www.ibm.com/think/topics/generative-ai

// =========================================================================
// LAMPIRAN
// =========================================================================
#pagebreak()
#set par(first-line-indent: 0pt, hanging-indent: 0pt)
#align(center)[#text(size: 14pt, weight: "bold")[LAMPIRAN]]
#v(1.5em)

*Lampiran 1 Sertifikat Magang* \
*(Sisipkan gambar/scan sertifikat menggunakan fungsi `#image(...)` di bawah ini)*

#pagebreak()
*Lampiran 2 Penilaian Magang dari Industri* \
*(Sisipkan gambar/scan form penilaian di bawah ini)*

#pagebreak()
*Lampiran 3 Logbook Activity*
#v(0.5em)
#table(
  columns: (1cm, 4.2cm, 1fr),
  align: (center, left, left),
  [*No*], [*Tanggal*], [*Aktivitas*],
  [1], [28 Juli -- 1 Agustus 2025], [Orientasi kantor, pengenalan SOP, dan pemahaman alur kerja.],
  [2], [4 Agustus -- 8 Agustus 2025], [Memahami jobdesk secara menyeluruh dan mempelajari tools kerja.],
)

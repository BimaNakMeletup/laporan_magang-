// =========================================================================
// KOMPONEN TANDA TANGAN HALAMAN PENGESAHAN
// =========================================================================
// Diadaptasi dari referensi: penandatangan / orang_ttd / pihak_ttd, lalu
// disatukan oleh halaman_pengesahan() supaya halaman industri & institusi
// memakai satu pola yang sama.
#import "data.typ": data

// Nama yang bertanda tangan (garis bawah + tebal).
// keterangan: baris di bawah nama (mis. NIM/NIP); tidak muncul bila none.
#let penandatangan(nama, keterangan: none) = [
  #underline(stroke: 0.7pt, text(nama, weight: "bold"))
  #if keterangan != none [ \ #keterangan]
]

// Orang pada blok tanda tangan: (nama: "..", nip?: "..")
// NIP hanya muncul kalau memang ada.
#let orang_ttd(o) = penandatangan(
  o.nama,
  keterangan: if "nip" in o { "NIP. " + o.nip } else { none },
)

// Satu pihak: label jabatan di atas, ruang tanda tangan, lalu nama (+NIP).
#let pihak_ttd(label, orang) = align(center)[
  #label
  #v(3.8em)
  #orang_ttd(orang)
]

// Halaman pengesahan lengkap (dipakai pengesahan industri & institusi).
//   judul     : judul halaman, mis. "HALAMAN PENGESAHAN INDUSTRI"
//   tanggal   : teks tanggal, mis. "31 Desember 2025"
//   penyusun  : (nama: "..", keterangan?: "..", peran?: [Penyusun]) atau none
//   kiri/kanan: (label: [..], orang: (nama: "..", nip?: ".."))
#let halaman_pengesahan(
  judul,
  tanggal,
  penyusun: none,
  kiri: none,
  kanan: none,
) = {
  set par(first-line-indent: 0pt)

  align(center)[#text(size: 14pt, weight: "bold")[#upper(judul)]]
  v(1.5em)

  table(
    columns: (4.2cm, 0.5cm, 1fr),
    stroke: none,
    inset: (x: 0pt, y: 5pt),
    [Tempat Magang], [:], [#data.tempat_magang],
    [Topik Magang], [:], [#data.judul],
    [Waktu Pelaksanaan], [:], [#data.waktu_pelaksanaan],
  )

  v(1em)
  par(justify: true)[
    Telah menyelesaikan kegiatan magang beserta laporannya dengan baik untuk melengkapi persyaratan menyelesaikan Tugas Akhir #data.program_diploma #data.institusi.
  ]

  v(1.5em)

  // Bagian tanda tangan tidak diratakan kanan-kiri (hindari spasi melebar).
  set par(justify: false)

  // Satu grid: penyusun di kanan atas, lalu pihak-pihak di bawahnya.
  grid(
    columns: (1fr, 1fr),
    column-gutter: 3em,
    row-gutter: 0.4em,
    rows: (auto, 3.6em, auto, 1.4em, auto, 3.8em, auto),

    [], align(right)[
      #data.kota, #tanggal
      #if penyusun != none and "peran" in penyusun [ \ #penyusun.peran]
    ],
    [], [],
    [], align(right)[
      #if penyusun != none [
        #penandatangan(penyusun.nama, keterangan: penyusun.at("keterangan", default: none))
      ]
    ],
    [], [],
    align(center)[#kiri.label], align(center)[#kanan.label],
    [], [],
    align(center)[#orang_ttd(kiri.orang)], align(center)[#orang_ttd(kanan.orang)],
  )
}

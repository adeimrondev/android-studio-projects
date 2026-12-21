package com.example.libraryapp

data class Buku(
    val id: Int = 0,
    val judul: String,
    val pengarang: String,
    val tahun: String,
    val stok: Int
)

data class Anggota(
    val id: Int = 0,
    val nama: String,
    val nim: String,
    val prodi: String
)

data class Peminjaman(
    val id: Int = 0,
    val judulBuku: String,
    val namaAnggota: String,
    val tglPinjam: String,
    val tglKembali: String,
    val status: String
)
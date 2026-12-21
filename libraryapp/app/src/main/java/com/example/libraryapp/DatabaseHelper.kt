package com.example.libraryapp

import android.content.ContentValues
import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper

class DatabaseHelper(context: Context) : SQLiteOpenHelper(context, DATABASE_NAME, null, DATABASE_VERSION) {

    companion object {
        const val DATABASE_NAME = "perpustakaan.db"
        const val DATABASE_VERSION = 1

        const val TABLE_BUKU = "buku"
        const val COL_BUKU_ID = "id"
        const val COL_BUKU_JUDUL = "judul"
        const val COL_BUKU_PENGARANG = "pengarang"
        const val COL_BUKU_TAHUN = "tahun"
        const val COL_BUKU_STOK = "stok"

        const val TABLE_ANGGOTA = "anggota"
        const val COL_ANGGOTA_ID = "id"
        const val COL_ANGGOTA_NAMA = "nama"
        const val COL_ANGGOTA_NIM = "nim"
        const val COL_ANGGOTA_PRODI = "prodi"

        const val TABLE_PINJAM = "peminjaman"
        const val COL_PINJAM_ID = "id"
        const val COL_PINJAM_BUKU_ID = "buku_id"
        const val COL_PINJAM_ANGGOTA_ID = "anggota_id"
        const val COL_PINJAM_TGL_PINJAM = "tgl_pinjam"
        const val COL_PINJAM_TGL_KEMBALI = "tgl_kembali"
        const val COL_PINJAM_STATUS = "status"
    }

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL("""
            CREATE TABLE $TABLE_BUKU (
                $COL_BUKU_ID INTEGER PRIMARY KEY AUTOINCREMENT,
                $COL_BUKU_JUDUL TEXT NOT NULL,
                $COL_BUKU_PENGARANG TEXT NOT NULL,
                $COL_BUKU_TAHUN TEXT NOT NULL,
                $COL_BUKU_STOK INTEGER NOT NULL
            )
        """.trimIndent())

        db.execSQL("""
            CREATE TABLE $TABLE_ANGGOTA (
                $COL_ANGGOTA_ID INTEGER PRIMARY KEY AUTOINCREMENT,
                $COL_ANGGOTA_NAMA TEXT NOT NULL,
                $COL_ANGGOTA_NIM TEXT NOT NULL,
                $COL_ANGGOTA_PRODI TEXT NOT NULL
            )
        """.trimIndent())

        db.execSQL("""
            CREATE TABLE $TABLE_PINJAM (
                $COL_PINJAM_ID INTEGER PRIMARY KEY AUTOINCREMENT,
                $COL_PINJAM_BUKU_ID INTEGER NOT NULL,
                $COL_PINJAM_ANGGOTA_ID INTEGER NOT NULL,
                $COL_PINJAM_TGL_PINJAM TEXT NOT NULL,
                $COL_PINJAM_TGL_KEMBALI TEXT NOT NULL,
                $COL_PINJAM_STATUS TEXT NOT NULL DEFAULT 'Dipinjam',
                FOREIGN KEY ($COL_PINJAM_BUKU_ID) REFERENCES $TABLE_BUKU($COL_BUKU_ID),
                FOREIGN KEY ($COL_PINJAM_ANGGOTA_ID) REFERENCES $TABLE_ANGGOTA($COL_ANGGOTA_ID)
            )
        """.trimIndent())

        insertSampleData(db)
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) {
        db.execSQL("DROP TABLE IF EXISTS $TABLE_PINJAM")
        db.execSQL("DROP TABLE IF EXISTS $TABLE_BUKU")
        db.execSQL("DROP TABLE IF EXISTS $TABLE_ANGGOTA")
        onCreate(db)
    }

    private fun insertSampleData(db: SQLiteDatabase) {
        val buku = listOf(
            Triple("Pemrograman Kotlin", "Budi Santoso", "2022"),
            Triple("Basis Data Modern", "Andi Wijaya", "2021"),
            Triple("Algoritma & Struktur Data", "Siti Rahayu", "2023"),
            Triple("Rekayasa Perangkat Lunak", "Dian Pratama", "2020")
        )
        buku.forEach { (judul, pengarang, tahun) ->
            val cv = ContentValues().apply {
                put(COL_BUKU_JUDUL, judul)
                put(COL_BUKU_PENGARANG, pengarang)
                put(COL_BUKU_TAHUN, tahun)
                put(COL_BUKU_STOK, 5)
            }
            db.insert(TABLE_BUKU, null, cv)
        }

        val anggota = listOf(
            Triple("Ahmad Fauzi", "2021001", "Teknik Informatika"),
            Triple("Rina Marlina", "2021002", "Sistem Informasi"),
            Triple("Doni Setiawan", "2021003", "Teknik Informatika")
        )
        anggota.forEach { (nama, nim, prodi) ->
            val cv = ContentValues().apply {
                put(COL_ANGGOTA_NAMA, nama)
                put(COL_ANGGOTA_NIM, nim)
                put(COL_ANGGOTA_PRODI, prodi)
            }
            db.insert(TABLE_ANGGOTA, null, cv)
        }
    }

    fun getAllBuku(): List<Buku> {
        val list = mutableListOf<Buku>()
        val cursor = readableDatabase.rawQuery("SELECT * FROM $TABLE_BUKU", null)
        while (cursor.moveToNext()) {
            list.add(Buku(cursor.getInt(0), cursor.getString(1), cursor.getString(2), cursor.getString(3), cursor.getInt(4)))
        }
        cursor.close()
        return list
    }

    fun insertBuku(buku: Buku): Boolean {
        val cv = ContentValues().apply {
            put(COL_BUKU_JUDUL, buku.judul)
            put(COL_BUKU_PENGARANG, buku.pengarang)
            put(COL_BUKU_TAHUN, buku.tahun)
            put(COL_BUKU_STOK, buku.stok)
        }
        return writableDatabase.insert(TABLE_BUKU, null, cv) != -1L
    }

    fun updateBuku(buku: Buku): Boolean {
        val cv = ContentValues().apply {
            put(COL_BUKU_JUDUL, buku.judul)
            put(COL_BUKU_PENGARANG, buku.pengarang)
            put(COL_BUKU_TAHUN, buku.tahun)
            put(COL_BUKU_STOK, buku.stok)
        }
        return writableDatabase.update(TABLE_BUKU, cv, "$COL_BUKU_ID=?", arrayOf(buku.id.toString())) > 0
    }

    fun deleteBuku(id: Int): Boolean {
        return writableDatabase.delete(TABLE_BUKU, "$COL_BUKU_ID=?", arrayOf(id.toString())) > 0
    }

    fun getAllAnggota(): List<Anggota> {
        val list = mutableListOf<Anggota>()
        val cursor = readableDatabase.rawQuery("SELECT * FROM $TABLE_ANGGOTA", null)
        while (cursor.moveToNext()) {
            list.add(Anggota(cursor.getInt(0), cursor.getString(1), cursor.getString(2), cursor.getString(3)))
        }
        cursor.close()
        return list
    }

    fun insertAnggota(anggota: Anggota): Boolean {
        val cv = ContentValues().apply {
            put(COL_ANGGOTA_NAMA, anggota.nama)
            put(COL_ANGGOTA_NIM, anggota.nim)
            put(COL_ANGGOTA_PRODI, anggota.prodi)
        }
        return writableDatabase.insert(TABLE_ANGGOTA, null, cv) != -1L
    }

    fun updateAnggota(anggota: Anggota): Boolean {
        val cv = ContentValues().apply {
            put(COL_ANGGOTA_NAMA, anggota.nama)
            put(COL_ANGGOTA_NIM, anggota.nim)
            put(COL_ANGGOTA_PRODI, anggota.prodi)
        }
        return writableDatabase.update(TABLE_ANGGOTA, cv, "$COL_ANGGOTA_ID=?", arrayOf(anggota.id.toString())) > 0
    }

    fun deleteAnggota(id: Int): Boolean {
        return writableDatabase.delete(TABLE_ANGGOTA, "$COL_ANGGOTA_ID=?", arrayOf(id.toString())) > 0
    }

    fun getAllPeminjaman(): List<Peminjaman> {
        val list = mutableListOf<Peminjaman>()
        val cursor = readableDatabase.rawQuery("""
            SELECT p.id, b.judul, a.nama, p.tgl_pinjam, p.tgl_kembali, p.status
            FROM $TABLE_PINJAM p
            JOIN $TABLE_BUKU b ON p.buku_id = b.id
            JOIN $TABLE_ANGGOTA a ON p.anggota_id = a.id
        """.trimIndent(), null)
        while (cursor.moveToNext()) {
            list.add(Peminjaman(cursor.getInt(0), cursor.getString(1), cursor.getString(2), cursor.getString(3), cursor.getString(4), cursor.getString(5)))
        }
        cursor.close()
        return list
    }

    fun insertPeminjaman(bukuId: Int, anggotaId: Int, tglPinjam: String, tglKembali: String): Boolean {
        val cv = ContentValues().apply {
            put(COL_PINJAM_BUKU_ID, bukuId)
            put(COL_PINJAM_ANGGOTA_ID, anggotaId)
            put(COL_PINJAM_TGL_PINJAM, tglPinjam)
            put(COL_PINJAM_TGL_KEMBALI, tglKembali)
            put(COL_PINJAM_STATUS, "Dipinjam")
        }
        return writableDatabase.insert(TABLE_PINJAM, null, cv) != -1L
    }

    fun kembalikanBuku(id: Int): Boolean {
        val cv = ContentValues().apply { put(COL_PINJAM_STATUS, "Dikembalikan") }
        return writableDatabase.update(TABLE_PINJAM, cv, "$COL_PINJAM_ID=?", arrayOf(id.toString())) > 0
    }

    fun getBukuList(): List<Pair<Int, String>> {
        val list = mutableListOf<Pair<Int, String>>()
        val cursor = readableDatabase.rawQuery("SELECT id, judul FROM $TABLE_BUKU WHERE stok > 0", null)
        while (cursor.moveToNext()) list.add(Pair(cursor.getInt(0), cursor.getString(1)))
        cursor.close()
        return list
    }

    fun getAnggotaList(): List<Pair<Int, String>> {
        val list = mutableListOf<Pair<Int, String>>()
        val cursor = readableDatabase.rawQuery("SELECT id, nama FROM $TABLE_ANGGOTA", null)
        while (cursor.moveToNext()) list.add(Pair(cursor.getInt(0), cursor.getString(1)))
        cursor.close()
        return list
    }
}
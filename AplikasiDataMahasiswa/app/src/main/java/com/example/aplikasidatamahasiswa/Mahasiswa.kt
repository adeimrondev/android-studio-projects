package com.example.aplikasidatamahasiswa

import android.os.Parcelable
import kotlinx.parcelize.Parcelize

@Parcelize
data class Mahasiswa(
    val nama: String,
    val nim: String,
    val email: String,
    val kota: String,
    val usia: Int
) : Parcelable
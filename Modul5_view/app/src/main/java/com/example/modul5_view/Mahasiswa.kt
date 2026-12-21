package com.example.modul5_view

import android.os.Parcelable
import kotlinx.parcelize.Parcelize

@Parcelize
data class Mahasiswa(
    val nama: String = "",
    val email: String = ""
) : Parcelable
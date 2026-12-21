package com.example.galerifoto

import androidx.compose.ui.graphics.Color

data class Foto(
    val id: Int,
    val judul: String,
    val lokasi: String,
    val deskripsi: String,
    val warnaSim: Color        // warna simulasi foto
)

val daftarFoto = listOf(
    Foto(1, "Kawah Putih", "Bandung, Jawa Barat",
        "Danau kawah vulkanik berwarna putih kehijauan dengan pemandangan alam yang memukau di ketinggian 2.194 mdpl.",
        Color(0xFF80CBC4)),
    Foto(2, "Raja Ampat", "Papua Barat",
        "Kepulauan tropis dengan keindahan bawah laut terbaik di dunia dan keanekaragaman hayati laut tertinggi.",
        Color(0xFF29B6F6)),
    Foto(3, "Bromo", "Probolinggo, Jawa Timur",
        "Gunung berapi aktif di tengah lautan pasir dengan pemandangan matahari terbit yang spektakuler.",
        Color(0xFFFFF8A65)),
    Foto(4, "Labuan Bajo", "Nusa Tenggara Timur",
        "Kota pelabuhan indah sebagai gerbang menuju Taman Nasional Komodo dan pulau-pulau eksotis.",
        Color(0xFF9CCC65)),
    Foto(5, "Tanah Lot", "Bali",
        "Pura Hindu yang berdiri di atas batu karang di tengah laut dengan latar matahari terbenam.",
        Color(0xFFEC407A)),
    Foto(6, "Dieng Plateau", "Wonosobo, Jawa Tengah",
        "Dataran tinggi vulkanik dengan telaga-telaga warna-warni dan candi-candi Hindu kuno.",
        Color(0xFF7E57C2)),
    Foto(7, "Ora Beach", "Maluku Tengah",
        "Pantai surga tersembunyi dengan air biru jernih dan hutan bakau yang rimbun.",
        Color(0xFF26A69A)),
    Foto(8, "Ngarai Sianok", "Bukittinggi, Sumatera Barat",
        "Lembah hijau yang membelah kota Bukittinggi dengan pemandangan ngarai yang dramatis.",
        Color(0xFF8D6E63))
)
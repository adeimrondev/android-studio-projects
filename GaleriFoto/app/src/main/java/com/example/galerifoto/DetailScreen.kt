package com.example.galerifoto

import androidx.compose.animation.Crossfade
import androidx.compose.animation.core.tween
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.ArrowBack
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.FavoriteBorder
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun DetailScreen(fotoId: Int, navController: NavController) {
    val foto = daftarFoto.find { it.id == fotoId } ?: return
    var disukai by remember { mutableStateOf(false) }

    Column(modifier = Modifier.fillMaxSize()) {
        // — — Top App Bar —————————————————————————————————————————————
        TopAppBar(
            title = { Text(foto.judul, maxLines = 1) },
            navigationIcon = {
                IconButton(onClick = { navController.popBackStack() }) {
                    Icon(Icons.Default.ArrowBack, null)
                }
            },
            actions = {
                IconButton(onClick = { disukai = !disukai }) {
                    Crossfade(
                        targetState = disukai,
                        animationSpec = tween(300),
                        label = "crossfade_like"
                    ) { liked ->
                        if (liked) {
                            Icon(Icons.Default.Favorite, null, tint = Color.Red)
                        } else {
                            Icon(Icons.Default.FavoriteBorder, null)
                        }
                    }
                }
            },
            colors = TopAppBarDefaults.topAppBarColors(
                containerColor = foto.warnaSim,
                titleContentColor = Color.White,
                navigationIconContentColor = Color.White,
                actionIconContentColor = Color.White
            )
        )

        // — — Hero Image simulasi —————————————————————————————————————————————
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .height(240.dp)
                .background(foto.warnaSim),
            contentAlignment = Alignment.Center
        ) {
            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                Text(
                    text = foto.judul.take(2).uppercase(),
                    fontSize = 72.sp,
                    fontWeight = FontWeight.Bold,
                    color = Color.White.copy(alpha = 0.4f)
                )
            }
        }

        // — — Konten —————————————————————————————————————————————
        Column(modifier = Modifier.padding(20.dp)) {
            Text(text = foto.judul, fontSize = 24.sp, fontWeight = FontWeight.Bold)
            Text(
                text = foto.lokasi,
                fontSize = 14.sp,
                color = Color.Gray,
                modifier = Modifier.padding(top = 4.dp, bottom = 16.dp)
            )

            HorizontalDivider()

            Spacer(Modifier.height(16.dp))
            Text(text = "Deskripsi", fontSize = 16.sp, fontWeight = FontWeight.SemiBold)
            Spacer(Modifier.height(8.dp))
            Text(text = foto.deskripsi, lineHeight = 24.sp, color = Color.DarkGray) // Perbaikan f.deskripsi ke foto.deskripsi

            Spacer(Modifier.height(24.dp))

            Crossfade(
                targetState = disukai,
                animationSpec = tween(500),
                label = "crossfade_status"
            ) { liked ->
                Text(
                    text = if (liked) "❤️  Ditambahkan ke Favorit" else "🤍  Belum difavoritkan",
                    fontSize = 14.sp,
                    color = if (liked) Color(0xFFC62828) else Color.Gray
                )
            }
        }
    }
}
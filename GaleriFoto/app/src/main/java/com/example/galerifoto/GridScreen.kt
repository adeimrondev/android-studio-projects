package com.example.galerifoto

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController

@Composable
fun GridScreen(navController: NavController) {
    Column(modifier = Modifier.fillMaxSize()) {
        // — — App Bar —————————————————————————————————————————————
        Surface(
            color = MaterialTheme.colorScheme.primary,
            shadowElevation = 4.dp
        ) {
            Box(modifier = Modifier.fillMaxWidth().padding(16.dp)) {
                Text(
                    text = "Galeri Wisata Indonesia",
                    fontSize = 20.sp,
                    fontWeight = FontWeight.Bold,
                    color = Color.White
                )
            }
        }

        // — — Grid 2 Kolom —————————————————————————————————————————
        LazyVerticalGrid(
            columns = GridCells.Fixed(2),
            contentPadding = PaddingValues(12.dp),
            horizontalArrangement = Arrangement.spacedBy(12.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp),
            modifier = Modifier.fillMaxSize()
        ) {
            items(daftarFoto, key = { it.id }) { foto ->
                KartuFotoGrid(
                    foto = foto,
                    onClick = { navController.navigate("detail/${foto.id}") }
                )
            }
        }
    }
}

@Composable
fun KartuFotoGrid(foto: Foto, onClick: () -> Unit) {
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .clickable { onClick() },
        elevation = CardDefaults.cardElevation(defaultElevation = 4.dp)
    ) {
        Column {
            // Simulasi gambar dengan Box berwarna
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(120.dp) // Memperbaiki eror .height(12.0.dp)
                    .background(color = foto.warnaSim),
                contentAlignment = Alignment.Center
            ) {
                Text(
                    text = foto.judul.first().toString(),
                    fontSize = 40.sp,
                    fontWeight = FontWeight.Bold,
                    color = Color.White.copy(alpha = 0.6f)
                )
            }

            // Judul & Lokasi
            Column(modifier = Modifier.padding(8.dp)) {
                Text(
                    text = foto.judul,
                    fontWeight = FontWeight.SemiBold,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Text(
                    text = foto.lokasi,
                    fontSize = 12.sp,
                    color = Color.Gray,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
            }
        }
    }
}
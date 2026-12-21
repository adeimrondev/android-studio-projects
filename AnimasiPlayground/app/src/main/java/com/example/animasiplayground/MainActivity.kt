package com.example.animasiplayground

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.animation.*
import androidx.compose.animation.core.*
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.animasiplayground.ui.theme.AnimasiPlaygroundTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            AnimasiPlaygroundTheme {
                Surface(
                    modifier = Modifier.fillMaxSize(),
                    color = MaterialTheme.colorScheme.background
                ) {
                    PlaygroundScreen()
                }
            }
        }
    }
}

@Composable
fun AnimasiSkalaAlpha() {
    // State pemicu: true = animasi aktif, false = posisi awal
    var aktif by remember { mutableStateOf(false) }

    // animate*AsState OTOMATIS menginterpolasi nilainya
    val skala by animateFloatAsState(
        targetValue = if (aktif) 1.5f else 1.0f,
        animationSpec = spring( // Menggunakan huruf kecil 'a' di awal
            dampingRatio = Spring.DampingRatioHighBouncy,
            stiffness = Spring.StiffnessLow
        ),
        label = "animasi_skala"
    )

    val alpha by animateFloatAsState(
        targetValue = if (aktif) 1.0f else 0.3f,
        animationSpec = tween(durationMillis = 600), // Menggunakan huruf kecil 'a' di awal
        label = "animasi_alpha"
    )

    Column(
        modifier = Modifier.fillMaxWidth().padding(16.dp),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Text(
            text = "1. Skala & Alpha",
            fontWeight = FontWeight.Bold,
            fontSize = 16.sp,
            modifier = Modifier.padding(bottom = 12.dp)
        )

        // Kotak yang diskala dan diubah alpha-nya
        Box(
            modifier = Modifier
                .size(80.dp)
                .scale(skala) // terapkan skala
                .alpha(alpha) // terapkan transparansi
                .background(Color(0xFF2E74B5)),
            contentAlignment = Alignment.Center
        ) {
            Text(
                text = if (aktif) "BESAR" else "KECIL",
                color = Color.White,
                fontWeight = FontWeight.Bold
            )
        }

        Spacer(Modifier.height(12.dp))

        Button(onClick = { aktif = !aktif }) {
            Text(text = if (aktif) "Kembalikan" else "Animasikan!")
        }
    }
}

@Composable
fun AnimasiWarnaDp() {
    var aktif by remember { mutableStateOf(false) }

    // Animasi WARNA - dari biru ke hijau
    val warna by animateColorAsState(
        targetValue = if (aktif) Color(0xFF2E74B5) else Color(0xFF1565C0), // Disesuaikan hex warnanya agar valid
        animationSpec = tween(durationMillis = 2000, easing = FastOutSlowInEasing),
        label = "animasi_warna"
    )

    // Animasi UKURAN (Dp) - dari 60dp ke 120dp
    val ukuran by animateDpAsState(
        targetValue = if (aktif) 120.dp else 60.dp,
        animationSpec = tween(durationMillis = 500),
        label = "animasi_ukuran"
    )

    Column(
        modifier = Modifier.fillMaxWidth().padding(16.dp),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Text(
            text = "2. Warna & Ukuran",
            fontWeight = FontWeight.Bold,
            fontSize = 16.sp,
            modifier = Modifier.padding(bottom = 12.dp)
        )

        Box(
            modifier = Modifier
                .size(ukuran) // ukuran berubah halus
                .background(warna, shape = MaterialTheme.shapes.medium) // warna berubah halus dengan rounded corner
        )

        Spacer(Modifier.height(12.dp))

        Button(onClick = { aktif = !aktif }) {
            Text(if (aktif) "Kembalikan" else "Ubah Warna & Ukuran")
        }
    }
}

@Composable
fun AnimasiVisibility() {
    var tampil by remember { mutableStateOf(true) }

    Column(
        modifier = Modifier.fillMaxWidth().padding(16.dp),
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Text(
            text = "3. AnimatedVisibility",
            fontWeight = FontWeight.Bold,
            fontSize = 16.sp,
            modifier = Modifier.padding(bottom = 12.dp)
        )

        // AnimatedVisibility OTOMATIS menjalankan animasi masuk/keluar
        AnimatedVisibility(
            visible = tampil,
            enter = expandVertically(expandFrom = Alignment.Top) + fadeIn(animationSpec = tween(400)), // Diubah ke huruf kecil 'a'
            exit = shrinkVertically(shrinkTowards = Alignment.Bottom) + fadeOut(animationSpec = tween(400))   // Diubah ke huruf kecil 'a'
        ) {
            Card(
                modifier = Modifier.fillMaxWidth(),
                colors = CardDefaults.cardColors(
                    containerColor = Color(0xFFFE3F2FD)
                )
            ) {
                Row(
                    modifier = Modifier.padding(16.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(text = "👋", fontSize = 32.sp)
                    Spacer(Modifier.width(12.dp))
                    Column {
                        Text(
                            text = "Halo, Saya Muncul!",
                            fontWeight = FontWeight.Bold
                        )
                        Text(
                            text = "Tekan tombol untuk menyembunyikan saya.",
                            fontSize = 13.sp
                        )
                    }
                }
            }
        }

        Spacer(Modifier.height(12.dp))

        Button(onClick = { tampil = !tampil }) {
            Text(if (tampil) "Sembunyikan" else "Tampilkan")
        }
    }
}

@Composable
fun PlaygroundScreen() {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState()) // bisa di-scroll
    ) {
        // — — Header —————————————————————————————————————————————
        Surface(
            color = MaterialTheme.colorScheme.primary,
            shadowElevation = 4.dp // Dipastikan sinkron dengan Material 3
        ) {
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(20.dp)
            ) {
                Column {
                    Text(
                        text = "Animasi Playground",
                        fontSize = 22.sp,
                        fontWeight = FontWeight.Bold,
                        color = Color.White
                    )
                    Text(
                        text = "Eksplorasi API animasi Jetpack Compose",
                        fontSize = 13.sp,
                        color = Color.White.copy(alpha = 0.8f)
                    )
                }
            }
        }

        Spacer(Modifier.height(8.dp))

        // — — Seksi 1: Skala & Alpha —————————————————————————————
        Card(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp, vertical = 8.dp),
            elevation = CardDefaults.cardElevation(defaultElevation = 2.dp) // Perbaikan sintaks agar tidak eror
        ) {
            AnimasiSkalaAlpha()
        }

        // — — Seksi 2: Warna & Ukuran —————————————————————————————
        Card(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp, vertical = 8.dp),
            elevation = CardDefaults.cardElevation(defaultElevation = 2.dp) // Perbaikan sintaks agar tidak eror
        ) {
            AnimasiWarnaDp()
        }

        // — — Seksi 3: AnimatedVisibility —————————————————————————————
        Card(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp, vertical = 8.dp),
            elevation = CardDefaults.cardElevation(defaultElevation = 2.dp) // Perbaikan sintaks agar tidak eror
        ) {
            AnimasiVisibility()
        }

        Spacer(Modifier.height(24.dp))
    }
}
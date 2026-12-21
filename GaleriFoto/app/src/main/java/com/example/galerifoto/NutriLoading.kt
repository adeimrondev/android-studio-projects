package com.example.galerifoto

import androidx.compose.animation.core.*
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.*
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

@Composable
fun NutriLoadingPreview() {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(24.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.Center
    ) {
        NutriLoadingSpinner()

        Spacer(modifier = Modifier.height(16.dp))

        Text(
            text = "NutriVision sedang memindai gizi...",
            fontSize = 15.sp,
            fontWeight = FontWeight.Medium,
            color = Color.DarkGray
        )
    }
}

@Composable
fun NutriLoadingSpinner() {
    val infiniteTransition = rememberInfiniteTransition(label = "loading_gizi")

    val sudutRotasi by infiniteTransition.animateFloat(
        initialValue = 0f,
        targetValue = 360f,
        animationSpec = infiniteRepeatable(
            animation = tween(durationMillis = 1000, easing = LinearEasing),
            repeatMode = RepeatMode.Restart
        ),
        label = "rotasi_spinner"
    )

    Canvas(
        modifier = Modifier
            .size(64.dp)
            .padding(4.dp)
    ) {
        drawCircle(
            color = Color(0xFFE0E0E0),
            style = Stroke(width = 6.dp.toPx())
        )

        drawArc(
            color = Color(0xFF4CAF50),
            startAngle = sudutRotasi,
            sweepAngle = 90f,
            useCenter = false,
            style = Stroke(
                width = 6.dp.toPx(),
                cap = StrokeCap.Round
            )
        )
    }
}

@Preview(showBackground = true)
@Composable
fun NutriLoadingTugasPreview() {
    NutriLoadingPreview()
}
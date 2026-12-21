package com.example.libraryapp

import android.content.Intent
import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import androidx.fragment.app.Fragment
import com.example.libraryapp.databinding.ActivityMainBinding

class MainActivity : AppCompatActivity() {

    private lateinit var binding: ActivityMainBinding

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityMainBinding.inflate(layoutInflater)
        setContentView(binding.root)

        loadFragment(BukuFragment())

        binding.bottomNavigation.setOnItemSelectedListener { item ->
            when (item.itemId) {
                R.id.nav_buku -> loadFragment(BukuFragment())
                R.id.nav_anggota -> loadFragment(AnggotaFragment())
                R.id.nav_peminjaman -> loadFragment(PeminjamanFragment())

                // LOGIKA BARU: Dialog Konfirmasi Logout
                R.id.nav_logout -> {
                    android.app.AlertDialog.Builder(this)
                        .setTitle("Logout")
                        .setMessage("Apakah Anda yakin ingin logout?")
                        .setPositiveButton("Ya") { _, _ ->
                            Toast.makeText(this, "Berhasil Keluar!", Toast.LENGTH_SHORT).show()

                            // Pindah kembali ke halaman LoginActivity
                            val intent = Intent(this, LoginActivity::class.java)
                            startActivity(intent)

                            // Tutup MainActivity agar tidak bisa di-back setelah keluar
                            finish()
                        }
                        .setNegativeButton("Batal") { dialog, _ ->
                            // Menutup dialog dan tetap berada di fragment saat ini
                            dialog.dismiss()
                        }
                        .show()
                }
            }
            true
        }
    }

    private fun loadFragment(fragment: Fragment) {
        supportFragmentManager.beginTransaction()
            .replace(R.id.fragment_container, fragment)
            .commit()
    }
}
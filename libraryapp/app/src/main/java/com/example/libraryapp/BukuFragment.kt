package com.example.libraryapp

import android.app.AlertDialog
import android.content.Intent
import android.os.Bundle
import android.view.LayoutInflater
import android.view.Menu
import android.view.MenuInflater
import android.view.MenuItem
import android.view.View
import android.view.ViewGroup
import android.widget.Toast
import androidx.fragment.app.Fragment
import androidx.recyclerview.widget.LinearLayoutManager
import com.example.libraryapp.databinding.DialogBukuBinding
import com.example.libraryapp.databinding.FragmentBukuBinding

class BukuFragment : Fragment() {

    private lateinit var binding: FragmentBukuBinding
    private lateinit var db: DatabaseHelper
    private lateinit var adapter: BukuAdapter

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?): View {
        binding = FragmentBukuBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        // Memberitahu Android bahwa fragment ini ikut menyumbang menu di bagian atas layar
        setHasOptionsMenu(true)

        db = DatabaseHelper(requireContext())

        adapter = BukuAdapter(
            onEdit = { showDialog(it) },
            onDelete = { buku ->
                AlertDialog.Builder(requireContext())
                    .setTitle("Hapus Buku")
                    .setMessage("Yakin hapus \"${buku.judul}\"?")
                    .setPositiveButton("Ya") { _, _ ->
                        db.deleteBuku(buku.id)
                        loadData()
                        Toast.makeText(requireContext(), "Buku dihapus", Toast.LENGTH_SHORT).show()
                    }
                    .setNegativeButton("Batal", null).show()
            }
        )

        binding.rvBuku.layoutManager = LinearLayoutManager(requireContext())
        binding.rvBuku.adapter = adapter
        binding.fabTambah.setOnClickListener { showDialog(null) }
        loadData()
    }

    // 1. Inflate menu logout khusus saat BukuFragment aktif
    override fun onCreateOptionsMenu(menu: Menu, inflater: MenuInflater) {
        inflater.inflate(R.menu.action_menu, menu)
        super.onCreateOptionsMenu(menu, inflater)
    }

    // 2. Logika ketika icon logout di pojok kanan atas diklik
    override fun onOptionsItemSelected(item: MenuItem): Boolean {
        if (item.itemId == R.id.menu_logout) {
            Toast.makeText(requireContext(), "Berhasil Keluar!", Toast.LENGTH_SHORT).show()

            // Tendang balik ke LoginActivity
            val intent = Intent(requireContext(), LoginActivity::class.java)
            startActivity(intent)

            // Tutup Activity utama agar admin tidak bisa klik tombol 'back' HP untuk masuk lagi
            activity?.finish()
            return true
        }
        return super.onOptionsItemSelected(item)
    }

    private fun loadData() {
        adapter.submitList(db.getAllBuku())
        binding.tvTotal.text = "Total Buku: ${db.getAllBuku().size}"
    }

    private fun showDialog(buku: Buku?) {
        val d = DialogBukuBinding.inflate(layoutInflater)
        buku?.let {
            d.etJudul.setText(it.judul)
            d.etPengarang.setText(it.pengarang)
            d.etTahun.setText(it.tahun)
            d.etStok.setText(it.stok.toString())
        }
        AlertDialog.Builder(requireContext())
            .setTitle(if (buku == null) "Tambah Buku" else "Edit Buku")
            .setView(d.root)
            .setPositiveButton("Simpan") { _, _ ->
                val judul = d.etJudul.text.toString().trim()
                val pengarang = d.etPengarang.text.toString().trim()
                val tahun = d.etTahun.text.toString().trim()
                val stok = d.etStok.text.toString().trim().toIntOrNull() ?: 0
                if (judul.isEmpty() || pengarang.isEmpty() || tahun.isEmpty()) {
                    Toast.makeText(requireContext(), "Semua field wajib diisi!", Toast.LENGTH_SHORT).show()
                    return@setPositiveButton
                }
                val newBuku = Buku(buku?.id ?: 0, judul, pengarang, tahun, stok)
                if (buku == null) db.insertBuku(newBuku) else db.updateBuku(newBuku)
                loadData()
                Toast.makeText(requireContext(), "Data disimpan!", Toast.LENGTH_SHORT).show()
            }
            .setNegativeButton("Batal", null).show()
    }
}
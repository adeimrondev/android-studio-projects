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
import android.widget.ArrayAdapter
import android.widget.Toast
import androidx.fragment.app.Fragment
import androidx.recyclerview.widget.LinearLayoutManager
import com.example.libraryapp.databinding.DialogPeminjamanBinding
import com.example.libraryapp.databinding.FragmentPeminjamanBinding
import java.text.SimpleDateFormat
import java.util.*

class PeminjamanFragment : Fragment() {

    private lateinit var binding: FragmentPeminjamanBinding
    private lateinit var db: DatabaseHelper
    private lateinit var adapter: PeminjamanAdapter

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?): View {
        binding = FragmentPeminjamanBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        // Aktifkan fitur menu option di atas fragment Peminjaman
        setHasOptionsMenu(true)

        db = DatabaseHelper(requireContext())

        adapter = PeminjamanAdapter(
            onKembali = { p ->
                AlertDialog.Builder(requireContext())
                    .setTitle("Kembalikan Buku")
                    .setMessage("Kembalikan \"${p.judulBuku}\"?")
                    .setPositiveButton("Ya") { _, _ ->
                        db.kembalikanBuku(p.id)
                        loadData()
                        Toast.makeText(requireContext(), "Buku dikembalikan!", Toast.LENGTH_SHORT).show()
                    }
                    .setNegativeButton("Batal", null).show()
            }
        )

        binding.rvPeminjaman.layoutManager = LinearLayoutManager(requireContext())
        binding.rvPeminjaman.adapter = adapter
        binding.fabTambah.setOnClickListener { showDialog() }
        loadData()
    }

    // 1. Inflate menu logout saat PeminjamanFragment aktif
    override fun onCreateOptionsMenu(menu: Menu, inflater: MenuInflater) {
        inflater.inflate(R.menu.action_menu, menu)
        super.onCreateOptionsMenu(menu, inflater)
    }

    // 2. Aksi logout saat icon diklik oleh Admin di tab peminjaman
    override fun onOptionsItemSelected(item: MenuItem): Boolean {
        if (item.itemId == R.id.menu_logout) {
            Toast.makeText(requireContext(), "Berhasil Keluar!", Toast.LENGTH_SHORT).show()

            // Pindah kembali ke LoginActivity
            val intent = Intent(requireContext(), LoginActivity::class.java)
            startActivity(intent)

            // Hancurkan activity utama agar aman dari tombol back HP
            activity?.finish()
            return true
        }
        return super.onOptionsItemSelected(item)
    }

    private fun loadData() { adapter.submitList(db.getAllPeminjaman()) }

    private fun showDialog() {
        val bukuList = db.getBukuList()
        val anggotaList = db.getAnggotaList()
        if (bukuList.isEmpty() || anggotaList.isEmpty()) {
            Toast.makeText(requireContext(), "Tambah buku dan anggota dulu!", Toast.LENGTH_SHORT).show()
            return
        }
        val d = DialogPeminjamanBinding.inflate(layoutInflater)
        d.spinnerBuku.adapter = ArrayAdapter(requireContext(), android.R.layout.simple_spinner_item, bukuList.map { it.second }).also { it.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item) }
        d.spinnerAnggota.adapter = ArrayAdapter(requireContext(), android.R.layout.simple_spinner_item, anggotaList.map { it.second }).also { it.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item) }
        val sdf = SimpleDateFormat("dd/MM/yyyy", Locale.getDefault())
        d.etTglPinjam.setText(sdf.format(Date()))
        val cal = Calendar.getInstance().apply { add(Calendar.DAY_OF_MONTH, 7) }
        d.etTglKembali.setText(sdf.format(cal.time))

        AlertDialog.Builder(requireContext())
            .setTitle("Tambah Peminjaman")
            .setView(d.root)
            .setPositiveButton("Simpan") { _, _ ->
                db.insertPeminjaman(
                    bukuList[d.spinnerBuku.selectedItemPosition].first,
                    anggotaList[d.spinnerAnggota.selectedItemPosition].first,
                    d.etTglPinjam.text.toString(),
                    d.etTglKembali.text.toString()
                )
                loadData()
                Toast.makeText(requireContext(), "Peminjaman dicatat!", Toast.LENGTH_SHORT).show()
            }
            .setNegativeButton("Batal", null).show()
    }
}
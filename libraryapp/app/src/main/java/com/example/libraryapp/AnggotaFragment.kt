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
import com.example.libraryapp.databinding.DialogAnggotaBinding
import com.example.libraryapp.databinding.FragmentAnggotaBinding

class AnggotaFragment : Fragment() {

    private lateinit var binding: FragmentAnggotaBinding
    private lateinit var db: DatabaseHelper
    private lateinit var adapter: AnggotaAdapter

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?): View {
        binding = FragmentAnggotaBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        // Aktifkan fitur menu option di atas fragment Anggota
        setHasOptionsMenu(true)

        db = DatabaseHelper(requireContext())

        adapter = AnggotaAdapter(
            onEdit = { showDialog(it) },
            onDelete = { anggota ->
                AlertDialog.Builder(requireContext())
                    .setTitle("Hapus Anggota")
                    .setMessage("Yakin hapus \"${anggota.nama}\"?")
                    .setPositiveButton("Ya") { _, _ ->
                        db.deleteAnggota(anggota.id)
                        loadData()
                        Toast.makeText(requireContext(), "Anggota dihapus", Toast.LENGTH_SHORT).show()
                    }
                    .setNegativeButton("Batal", null).show()
            }
        )

        binding.rvAnggota.layoutManager = LinearLayoutManager(requireContext())
        binding.rvAnggota.adapter = adapter
        binding.fabTambah.setOnClickListener { showDialog(null) }
        loadData()
    }

    // 1. Inflate menu logout saat AnggotaFragment aktif
    override fun onCreateOptionsMenu(menu: Menu, inflater: MenuInflater) {
        inflater.inflate(R.menu.action_menu, menu)
        super.onCreateOptionsMenu(menu, inflater)
    }

    // 2. Aksi logout saat icon diklik oleh Admin
    override fun onOptionsItemSelected(item: MenuItem): Boolean {
        if (item.itemId == R.id.menu_logout) {
            Toast.makeText(requireContext(), "Berhasil Keluar!", Toast.LENGTH_SHORT).show()

            // Pindah kembali ke LoginActivity
            val intent = Intent(requireContext(), LoginActivity::class.java)
            startActivity(intent)

            // Hancurkan activity utama agar tidak bisa di-back pasca logout
            activity?.finish()
            return true
        }
        return super.onOptionsItemSelected(item)
    }

    private fun loadData() {
        adapter.submitList(db.getAllAnggota())
        binding.tvTotal.text = "Total Anggota: ${db.getAllAnggota().size}"
    }

    private fun showDialog(anggota: Anggota?) {
        val d = DialogAnggotaBinding.inflate(layoutInflater)
        anggota?.let {
            d.etNama.setText(it.nama)
            d.etNim.setText(it.nim)
            d.etProdi.setText(it.prodi)
        }
        AlertDialog.Builder(requireContext())
            .setTitle(if (anggota == null) "Tambah Anggota" else "Edit Anggota")
            .setView(d.root)
            .setPositiveButton("Simpan") { _, _ ->
                val nama = d.etNama.text.toString().trim()
                val nim = d.etNim.text.toString().trim()
                val prodi = d.etProdi.text.toString().trim()
                if (nama.isEmpty() || nim.isEmpty() || prodi.isEmpty()) {
                    Toast.makeText(requireContext(), "Semua field wajib diisi!", Toast.LENGTH_SHORT).show()
                    return@setPositiveButton
                }
                val newAnggota = Anggota(anggota?.id ?: 0, nama, nim, prodi)
                if (anggota == null) db.insertAnggota(newAnggota) else db.updateAnggota(newAnggota)
                loadData()
                Toast.makeText(requireContext(), "Data disimpan!", Toast.LENGTH_SHORT).show()
            }
            .setNegativeButton("Batal", null).show()
    }
}
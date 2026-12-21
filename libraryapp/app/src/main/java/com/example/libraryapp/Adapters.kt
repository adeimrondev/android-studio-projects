package com.example.libraryapp

import android.view.LayoutInflater
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.example.libraryapp.databinding.ItemAnggotaBinding
import com.example.libraryapp.databinding.ItemBukuBinding
import com.example.libraryapp.databinding.ItemPeminjamanBinding

class BukuAdapter(
    private val onEdit: (Buku) -> Unit,
    private val onDelete: (Buku) -> Unit
) : RecyclerView.Adapter<BukuAdapter.ViewHolder>() {
    private var list = listOf<Buku>()
    fun submitList(newList: List<Buku>) { list = newList; notifyDataSetChanged() }
    inner class ViewHolder(val binding: ItemBukuBinding) : RecyclerView.ViewHolder(binding.root)
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int) =
        ViewHolder(ItemBukuBinding.inflate(LayoutInflater.from(parent.context), parent, false))
    override fun onBindViewHolder(holder: ViewHolder, position: Int) {
        val b = list[position]
        holder.binding.apply {
            tvJudul.text = b.judul
            tvPengarang.text = "✍️ ${b.pengarang}"
            tvTahun.text = "📅 ${b.tahun}"
            tvStok.text = "📦 Stok: ${b.stok}"
            btnEdit.setOnClickListener { onEdit(b) }
            btnHapus.setOnClickListener { onDelete(b) }
        }
    }
    override fun getItemCount() = list.size
}

class AnggotaAdapter(
    private val onEdit: (Anggota) -> Unit,
    private val onDelete: (Anggota) -> Unit
) : RecyclerView.Adapter<AnggotaAdapter.ViewHolder>() {
    private var list = listOf<Anggota>()
    fun submitList(newList: List<Anggota>) { list = newList; notifyDataSetChanged() }
    inner class ViewHolder(val binding: ItemAnggotaBinding) : RecyclerView.ViewHolder(binding.root)
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int) =
        ViewHolder(ItemAnggotaBinding.inflate(LayoutInflater.from(parent.context), parent, false))
    override fun onBindViewHolder(holder: ViewHolder, position: Int) {
        val a = list[position]
        holder.binding.apply {
            tvNama.text = a.nama
            tvNim.text = "🎓 NIM: ${a.nim}"
            tvProdi.text = "📚 ${a.prodi}"
            btnEdit.setOnClickListener { onEdit(a) }
            btnHapus.setOnClickListener { onDelete(a) }
        }
    }
    override fun getItemCount() = list.size
}

class PeminjamanAdapter(
    private val onKembali: (Peminjaman) -> Unit
) : RecyclerView.Adapter<PeminjamanAdapter.ViewHolder>() {
    private var list = listOf<Peminjaman>()
    fun submitList(newList: List<Peminjaman>) { list = newList; notifyDataSetChanged() }
    inner class ViewHolder(val binding: ItemPeminjamanBinding) : RecyclerView.ViewHolder(binding.root)
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int) =
        ViewHolder(ItemPeminjamanBinding.inflate(LayoutInflater.from(parent.context), parent, false))
    override fun onBindViewHolder(holder: ViewHolder, position: Int) {
        val p = list[position]
        holder.binding.apply {
            tvJudulBuku.text = "📖 ${p.judulBuku}"
            tvNamaAnggota.text = "👤 ${p.namaAnggota}"
            tvTanggal.text = "📅 Pinjam: ${p.tglPinjam} | Kembali: ${p.tglKembali}"
            tvStatus.text = p.status
            tvStatus.setTextColor(if (p.status == "Dipinjam") android.graphics.Color.RED else android.graphics.Color.parseColor("#2E7D32"))
            btnKembali.visibility = if (p.status == "Dipinjam") android.view.View.VISIBLE else android.view.View.GONE
            btnKembali.setOnClickListener { onKembali(p) }
        }
    }
    override fun getItemCount() = list.size
}
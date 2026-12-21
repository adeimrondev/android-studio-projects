package com.example.modul8_appbar

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.fragment.app.Fragment
import com.example.modul8_appbar.databinding.ActivityMenuFragmentBinding

class MenuFragment : Fragment() {

    private var _binding: ActivityMenuFragmentBinding? = null
    private val binding get() = _binding!!

    override fun onCreateView(
        inflater: LayoutInflater,
        container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View {
        // Menggunakan binding yang sesuai dengan nama file activity_menu_fragment.xml
        _binding = ActivityMenuFragmentBinding.inflate(inflater, container, false)
        return binding.root
    }

    override fun onDestroyView() {
        super.onDestroyView()
        _binding = null
    }
}
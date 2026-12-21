package com.example.modul8_navigation_drawer

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.fragment.app.Fragment

class HomeFragment : Fragment() {
    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        // Kita pakai layout fragment_inbox sementara dulu agar dijamin aman dan tidak crash
        return inflater.inflate(R.layout.fragment_inbox, container, false)
    }
}
package com.example.modul9_retrofit

import android.app.AlertDialog
import android.os.Bundle
import android.widget.ImageView
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import retrofit2.Call
import retrofit2.Callback
import retrofit2.Response

class MainActivity : AppCompatActivity() {

    private lateinit var recyclerView: RecyclerView
    private lateinit var newsAdapter: NewsAdapter

    private fun showErrorDialog(message: String) {
        val builder = AlertDialog.Builder(this)
        builder.setTitle("Error")
        builder.setMessage(message)
        builder.setPositiveButton("OK") { dialog, _ -> dialog.dismiss() }
        val dialog = builder.create()
        dialog.show()
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        val headerImage = findViewById<ImageView>(R.id.headerImage)
        val headerTitle = findViewById<TextView>(R.id.headerTitle)
        recyclerView = findViewById(R.id.recyclerView)
        recyclerView.layoutManager = LinearLayoutManager(this)

        NewsApiClient.instance.getNews().enqueue(object : Callback<NewsResponse> {
            override fun onResponse(call: Call<NewsResponse>, response: Response<NewsResponse>) {
                if (response.isSuccessful) {
                    val newsData = response.body()
                    val news = newsData?.data ?: emptyList()

                    if (news.isNotEmpty()) {
                        headerTitle.text = "CNN Indonesia - Terbaru"
                        Glide.with(this@MainActivity).load(news[0].image?.large).into(headerImage)
                    }

                    newsAdapter = NewsAdapter(news)
                    recyclerView.adapter = newsAdapter
                } else {
                    showErrorDialog("Sepertinya ada masalah.....")
                }
            }

            override fun onFailure(call: Call<NewsResponse>, t: Throwable) {
                showErrorDialog("An error occurred: ${t.message}")
            }
        })
    }
}
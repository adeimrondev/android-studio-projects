package com.example.modul9_retrofit

data class NewsResponse(
    val messages: String?,
    val total: Int,
    val data: List<NewsItem>
)

data class NewsItem(
    val link: String,
    val title: String,
    val isoDate: String,
    val contentSnippet: String,
    val image: NewsImage?
)

data class NewsImage(
    val small: String?,
    val large: String?
)
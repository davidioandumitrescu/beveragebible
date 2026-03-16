package com.example.beveragebible.models

data class Ingredient (
    var id: Int,
    var name: String,
    var alcoholContent: Int,
    var details: String? = null
)
{}
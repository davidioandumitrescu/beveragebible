package com.example.beveragebible.models

import com.example.beveragebible.R

data class Cocktail(
    val id: Int,                           // Unique ID for the cocktail
    var name: String,                      // Name of the cocktail (e.g., "Mojito")
    var ingredients: List<Ingredient>,     // List of ingredients
    var instructions: String,              // Preparation instructions
    var flavorProfile: List<String>,       // List of flavor profile tags (e.g., ["Bitter", "Sour"])
    var suggestedSnacks: String? = null,
    var usedId: Int? = null,
    var imageResourceId: Int = R.drawable.placeholder_image
)
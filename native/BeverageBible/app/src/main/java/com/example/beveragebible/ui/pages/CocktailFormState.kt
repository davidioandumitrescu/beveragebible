package com.example.beveragebible.ui.pages

import com.example.beveragebible.R
import com.example.beveragebible.models.Ingredient

data class CocktailFormState(
    var id: Int = 0,
    var name: String = "",
    var ingredients: List<Ingredient> = mutableListOf(),
    var instructions: String = "",
    var flavorProfile: List<String> = listOf(),
    var suggestedSnacks: String? = null,
    var imageResourceId: Int = R.drawable.placeholder_image
)

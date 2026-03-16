package com.example.beveragebible.data

import com.example.beveragebible.models.Cocktail

object CocktailRepo {

    private val cocktails = MockData.cocktailList

    fun addCocktail(cocktail: Cocktail) {
        cocktails.add(cocktail)
    }

    fun getAllCocktails(): List<Cocktail> {
        return cocktails
    }

    fun getCocktailById(id: Int): Cocktail? {
        return cocktails.find { it.id == id }
    }

    fun updateCocktail(cocktail: Cocktail) {
        val index = cocktails.indexOfFirst { it.id == cocktail.id }
        if (index != -1) {
            cocktails[index] = cocktail
        }
    }

    fun deleteCocktail(id: Int) {
        val index = cocktails.indexOfFirst { it.id == id }
        if (index != -1) {
            cocktails.removeAt(index)
        }
    }

    fun deleteAllCocktails() {
        cocktails.clear()
    }


}
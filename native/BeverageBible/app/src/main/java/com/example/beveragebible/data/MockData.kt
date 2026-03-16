package com.example.beveragebible.data

import com.example.beveragebible.R
import com.example.beveragebible.models.Cocktail
import com.example.beveragebible.models.Ingredient
import com.example.beveragebible.models.User

object MockData {

    val ingredientList = mutableListOf(
        Ingredient(0, "Water", 0, "A clear liquid essential for life"),
        Ingredient(1, "Vodka", 40, "A clear distilled alcoholic beverage"),
        Ingredient(2, "Gin", 40, "A clear distilled alcoholic beverage"),
        Ingredient(3, "Rum", 40, "A clear distilled alcoholic beverage"),
        Ingredient(4, "Tequila", 40, "A clear distilled alcoholic beverage"),
        Ingredient(5, "Whiskey", 40, "A clear distilled alcoholic beverage"),
        Ingredient(6, "Bourbon", 40, "A clear distilled alcoholic beverage"),
        Ingredient(7, "Scotch", 40, "A clear distilled alcoholic beverage"),
        Ingredient(8, "Brandy", 40, "A clear distilled alcoholic beverage"),
        Ingredient(9, "Cognac", 40, "A clear distilled alcoholic beverage"),
        Ingredient(10,"Mint Leaves", 0, "Aromatic leaves used in many cocktails"),
        Ingredient(11,"Simple Syrup", 0, "A sweet syrup made from sugar and water"),
        Ingredient(12,"Lime Juice", 0, "Freshly squeezed lime juice"),
        Ingredient(13,"Lemon Juice", 0, "Freshly squeezed lemon juice"),
        Ingredient(14,"Orange Juice", 0, "Freshly squeezed orange juice"),
        Ingredient(15,"Cranberry Juice", 0, "Sweetened cranberry juice"),
        Ingredient(16,"Ginger Beer", 0, "A carbonated ginger beverage"),
        Ingredient (17, "Club Soda", 0, "A carbonated water"),
        Ingredient(18,"Triple Sec", 0, "An orange-flavored liqueur"),
    )

    var userList = mutableListOf(
        User(1, "admin", "admin", true),
        User(2, "user1", "user1", false),
        User(3, "user2", "user2", false),
    )

    var cocktailList = mutableListOf(
        Cocktail(
            1,
            "Mojito",
            listOf(ingredientList[1], ingredientList[10], ingredientList[11], ingredientList[12], ingredientList[17]),
            "Muddle mint leaves and simple syrup in a glass. Add lime juice and rum. Fill glass with ice and top with club soda. Garnish with mint leaves.",
            listOf("Sour", "Refreshing"),
            "Tortilla chips and salsa",
            2,
            R.drawable.mojito
        ),
        Cocktail(
            2,
            "Margarita",
            listOf(ingredientList[4], ingredientList[10], ingredientList[11], ingredientList[12], ingredientList[17]),
            "Rub the rim of the glass with a lime wedge and dip in salt. Shake all ingredients with ice and strain into the glass.",
            listOf("Sour", "Refreshing"),
            "Tortilla chips and salsa",
            3,
            R.drawable.margarita
        ),

        Cocktail(
            3,
            "Cosmopolitan",
            listOf(ingredientList[1], ingredientList[11], ingredientList[12], ingredientList[13], ingredientList[15]),
            "Shake all ingredients with ice and strain into a chilled glass.",
            listOf("Sour", "Refreshing"),
            "Tortilla chips and salsa",
            3,
            R.drawable.cosmopolitan
        ),

        Cocktail(
            4,
            "Old Fashioned",
            listOf(ingredientList[5], ingredientList[11], ingredientList[18]),
            "Muddle sugar and bitters in a glass. Add whiskey and ice. Stir until chilled.",
            listOf("Bitter", "Strong"),
            "Tortilla chips and salsa",
            2,
            R.drawable.old_fashioned
        ),

        Cocktail(
            5,
            "Mai Tai",
            listOf(ingredientList[3], ingredientList[4], ingredientList[11], ingredientList[12], ingredientList[13]),
            "Shake all ingredients with ice and strain into a glass.",
            listOf("Sour", "Refreshing"),
            "Tortilla chips and salsa",
            2,
            R.drawable.mai_tai
        ),

        Cocktail(
            6,
            "Martini",
            listOf(ingredientList[2], ingredientList[11], ingredientList[18]),
            "Stir all ingredients with ice and strain into a glass.",
            listOf("Strong", "Refreshing"),
            "Tortilla chips and salsa",
            3,
            R.drawable.martini
        ),

        Cocktail(
            7,
            "Whiskey Sour",
            listOf(ingredientList[5], ingredientList[11], ingredientList[12]),
            "Shake all ingredients with ice and strain into a glass.",
            listOf("Sour", "Strong"),
            "Tortilla chips and salsa",
            2,
            R.drawable.whiskey_sour
        ),
    )


}

package com.example.beveragebible

import AddCocktailScreen
import EditCocktailScreen
import com.example.beveragebible.data.MockData
import com.example.beveragebible.models.Cocktail
import com.example.beveragebible.ui.pages.CocktailFormState
import com.example.beveragebible.ui.pages.CocktailDetailScreen
import com.example.beveragebible.ui.pages.CocktailListScreen
import com.example.beveragebible.ui.theme.BeverageBibleTheme

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
class MainActivity : ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            BeverageBibleTheme() {
                val navController = rememberNavController()
                MainNavGraph(navController = navController)
            }
        }
    }
}

@Composable
fun MainNavGraph(navController: NavHostController) {
    NavHost(navController = navController, startDestination = "cocktailList") {

        // Cocktail List Screen
        composable("cocktailList") {
            CocktailListScreen (
                cocktails = MockData.cocktailList,
                onCocktailClick = { cocktailId ->
                    navController.navigate("cocktailDetail/$cocktailId")
                },
                onAddClick = {
                    navController.navigate("addCocktail")
                }
            )
        }

        // Add Cocktail Screen
        composable("addCocktail") {
            AddCocktailScreen(
                ingredientsList = MockData.ingredientList,
                onSaveClick = { formState ->
                    val newCocktail = Cocktail(
                        id = MockData.cocktailList.size + 1,
                        name = formState.name,
                        ingredients = formState.ingredients,
                        instructions = formState.instructions,
                        flavorProfile = formState.flavorProfile,
                        suggestedSnacks = formState.suggestedSnacks,
                        imageResourceId = formState.imageResourceId
                    )
                    MockData.cocktailList.add(newCocktail)
                    navController.popBackStack() // Navigate back to the list after saving
                }
            )
        }

        // Edit Cocktail Screen
        composable("editCocktail/{cocktailId}") { backStackEntry ->
            val cocktailId = backStackEntry.arguments?.getString("cocktailId")?.toInt() ?: 0
            val existingCocktail = MockData.cocktailList.find { it.id == cocktailId }
            existingCocktail?.let {
                EditCocktailScreen(
                    existingCocktail = it,
                    ingredientsList = MockData.ingredientList,
                    onSaveClick = { formState ->
                        it.name = formState.name
                        it.ingredients = formState.ingredients
                        it.instructions = formState.instructions
                        it.flavorProfile = formState.flavorProfile
                        it.suggestedSnacks = formState.suggestedSnacks
                        it.imageResourceId = formState.imageResourceId
                        navController.popBackStack() // Navigate back to the list after saving
                    }
                )
            }
        }

        // Cocktail Detail Screen
        composable("cocktailDetail/{cocktailId}") { backStackEntry ->
            val cocktailId = backStackEntry.arguments?.getString("cocktailId")?.toInt() ?: 0
            val cocktail = MockData.cocktailList.find { it.id == cocktailId }
            cocktail?.let {
                CocktailDetailScreen(
                    cocktail = it,
                    onDeleteClick = { id ->
                        MockData.cocktailList.removeAll { it.id == id }
                        navController.popBackStack() // Navigate back after deleting
                    },
                    onEditClick = { id ->
                        navController.navigate("editCocktail/$id")
                    }
                )
            }
        }
    }
}



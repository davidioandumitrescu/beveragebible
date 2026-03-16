package com.example.beveragebible.ui.pages


import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.text.BasicText
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.runtime.snapshots.SnapshotStateList
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.beveragebible.models.Cocktail
import com.example.beveragebible.models.Ingredient


@Composable
fun IngredientDropdown(
    ingredientsList: List<Ingredient>,
    selectedIngredients: SnapshotStateList<Ingredient>,
    onIngredientSelected: (Ingredient) -> Unit
) {
    var expanded by remember { mutableStateOf(false) }

    Box(modifier = Modifier
        .fillMaxWidth()
        .background(Color(0xFFF5F5F5))
        .clickable { expanded = true }
        .padding(16.dp)
    ) {
        Text(
            text = "Select ingredient",
            fontSize = 16.sp,
            color = Color.Gray
        )

        DropdownMenu(
            expanded = expanded,
            onDismissRequest = { expanded = false }
        ) {
            ingredientsList.forEach { ingredient ->
                DropdownMenuItem(
                    text = { Text(ingredient.name) },
                    onClick = {
                        onIngredientSelected(ingredient)
                        expanded = false
                    }
                )
            }
        }
    }
}

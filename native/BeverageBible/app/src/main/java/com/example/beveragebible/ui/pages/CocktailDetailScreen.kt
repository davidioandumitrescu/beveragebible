package com.example.beveragebible.ui.pages

import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.text.BasicText
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.style.LineHeightStyle
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import com.example.beveragebible.models.Cocktail

@Composable
fun CocktailDetailScreen(
    cocktail: Cocktail,
    onDeleteClick: (Int) -> Unit = {},
    onEditClick: (Int) -> Unit = {}
) {
    var showDeleteDialog by remember { mutableStateOf(false) }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(Color(0xFFF5F5F5))
            .padding(16.dp)
    ) {
        // Cocktail Image
        Image(
            painter = painterResource(id = cocktail.imageResourceId),
            contentDescription = "Cocktail Image",
            contentScale = ContentScale.Fit, // Ensures the whole image fits without cropping
            modifier = Modifier
                .fillMaxWidth()
                .height(200.dp)
                .clip(MaterialTheme.shapes.medium) // Rounds the corners
                // Adds a border
        )


        Spacer(modifier = Modifier.height(16.dp))

        Text(
            text = cocktail.name,
            style = MaterialTheme.typography.titleLarge,
            modifier = Modifier.align(Alignment.CenterHorizontally)
        )

        Spacer(modifier = Modifier.height(16.dp))

        // Ingredients Section
        Text(
            text = "Ingredients:",
            style = MaterialTheme.typography.bodyLarge,
            modifier = Modifier.align(Alignment.CenterHorizontally)
        )
        Spacer(modifier = Modifier.height(8.dp))

        if (cocktail.ingredients.isNotEmpty()) {
            Column(
                modifier = Modifier.align(Alignment.CenterHorizontally)
            ) {
                cocktail.ingredients.forEach { ingredient ->
                    Text(
                        text = "- ${ingredient.name}",
                        style = MaterialTheme.typography.bodySmall,
                        modifier = Modifier.align(Alignment.CenterHorizontally)
                    )
                }
            }
        } else {
            Text(
                text = "No ingredients available",
                style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant,
                modifier = Modifier.align(Alignment.CenterHorizontally)
            )
        }

        Spacer(modifier = Modifier.height(16.dp))

        // Instructions Section
        Text(
            text = "Instructions:",
            style = MaterialTheme.typography.bodyLarge,
            modifier = Modifier.align(Alignment.CenterHorizontally)
        )
        Spacer(modifier = Modifier.height(8.dp))
        Text(
            text = cocktail.instructions,
            style = MaterialTheme.typography.bodySmall,
            modifier = Modifier.align(Alignment.CenterHorizontally)
        )

        Spacer(modifier = Modifier.height(16.dp))

        // Suggested Snacks Section
        Text(
            text = "Suggested Snacks:",
            style = MaterialTheme.typography.bodyLarge,
            modifier = Modifier.align(Alignment.CenterHorizontally)
        )
        Spacer(modifier = Modifier.height(8.dp))
        Text(
            text = cocktail.suggestedSnacks ?: "None",
            style = MaterialTheme.typography.bodySmall,
            modifier = Modifier.align(Alignment.CenterHorizontally)
        )

        Spacer(modifier = Modifier.height(16.dp))

        // Edit and Delete Buttons
        Row(
            horizontalArrangement = Arrangement.SpaceEvenly,
            modifier = Modifier.fillMaxWidth()
        ) {
            Button(
                onClick = { onEditClick(cocktail.id) },
                colors = ButtonDefaults.buttonColors(
                    containerColor = Color(0xff9e7557), // Green color for Edit button
                    contentColor = Color.White // White text color
                )
            ) {
                Text("Edit")
            }

            // Delete Button with Custom Color
            Button(
                onClick = { showDeleteDialog = true },
                colors = ButtonDefaults.buttonColors(
                    containerColor = Color(0xff9e7557), // Red color for Delete button
                    contentColor = Color.White // White text color
                )
            ) {
                Text("Delete")
            }
        }

        // Delete Confirmation Dialog
        if (showDeleteDialog) {
            AlertDialog(
                onDismissRequest = { showDeleteDialog = false },
                title = { Text(text = "Confirm Delete") },
                text = { Text(text = "Are you sure you want to delete this cocktail?") },
                confirmButton = {
                    Button(onClick = {
                        onDeleteClick(cocktail.id)
                        showDeleteDialog = false
                    }) {
                        Text("Yes")
                    }
                },
                dismissButton = {
                    Button(onClick = { showDeleteDialog = false }) {
                        Text("No")
                    }
                }
            )
        }
    }
}

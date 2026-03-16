import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.beveragebible.models.Cocktail
import com.example.beveragebible.models.Ingredient
import com.example.beveragebible.ui.pages.CocktailFormState
import com.example.beveragebible.ui.pages.IngredientDropdown

@Composable
fun CocktailFormScreen(
    title: String,
    initialFormState: CocktailFormState = CocktailFormState(),
    ingredientsList: List<Ingredient>,
    onSaveClick: (CocktailFormState) -> Unit
) {
    var name by remember { mutableStateOf(initialFormState.name) }
    var selectedIngredients = remember { mutableStateListOf<Ingredient>().apply { addAll(initialFormState.ingredients) } }
    var instructions by remember { mutableStateOf(initialFormState.instructions) }
    var suggestedSnacks by remember { mutableStateOf(initialFormState.suggestedSnacks ?: "") }
    var imageResourceId by remember { mutableStateOf(initialFormState.imageResourceId) }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(16.dp)
    ) {
        // Header
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween
        ) {
            Text(text = title, style = MaterialTheme.typography.titleLarge, fontSize = 24.sp)
            Button(onClick = {
                val newFormState = CocktailFormState(
                    name = name,
                    ingredients = selectedIngredients.toList(),
                    instructions = instructions,
                    flavorProfile = listOf(),
                    suggestedSnacks = suggestedSnacks,
                    imageResourceId = imageResourceId
                )
                onSaveClick(newFormState)
            },colors = ButtonDefaults.buttonColors(
                containerColor = Color(0xff9e7557), // Green color for Edit button
                contentColor = Color.White // White text color
            )) {
                Text(text = "Save")
            }
        }

        Spacer(modifier = Modifier.height(16.dp))

        // Cocktail Name Input
        Text(text = "Cocktail Name")
        BasicTextField(
            value = name,
            onValueChange = { name = it },
            modifier = Modifier
                .fillMaxWidth()
                .background(Color(0xFFF5F5F5))
                .padding(16.dp),
            textStyle = TextStyle(fontSize = 18.sp),
            decorationBox = { innerTextField ->
                if (name.isEmpty()) Text("Enter cocktail name")
                innerTextField()
            }
        )

        Spacer(modifier = Modifier.height(16.dp))

        // Ingredients Section
        Text(text = "Ingredients")
        IngredientDropdown(
            ingredientsList = ingredientsList,
            selectedIngredients = selectedIngredients,
            onIngredientSelected = { ingredient ->
                if (!selectedIngredients.contains(ingredient)) {
                    selectedIngredients.add(ingredient)
                }
            }
        )

        // Display Selected Ingredients
        Column {
            selectedIngredients.forEach { ingredient ->
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(vertical = 4.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(text = ingredient.name, modifier = Modifier.weight(1f))
                    IconButton(onClick = {
                        selectedIngredients.remove(ingredient)
                    }) {
                        Icon(
                            imageVector = Icons.Default.Delete,
                            contentDescription = "Remove ingredient"
                        )
                    }
                }
            }
        }

        Spacer(modifier = Modifier.height(16.dp))

        // Instructions Input
        Text(text = "Instructions")
        BasicTextField(
            value = instructions,
            onValueChange = { instructions = it },
            modifier = Modifier
                .fillMaxWidth()
                .height(100.dp)
                .background(Color(0xFFF5F5F5))
                .padding(16.dp),
            textStyle = TextStyle(fontSize = 16.sp),
            decorationBox = { innerTextField ->
                if (instructions.isEmpty()) Text("Enter instructions")
                innerTextField()
            }
        )

        Spacer(modifier = Modifier.height(16.dp))

        // Suggested Snacks Input
        Text(text = "Suggested Snacks")
        BasicTextField(
            value = suggestedSnacks,
            onValueChange = { suggestedSnacks = it },
            modifier = Modifier
                .fillMaxWidth()
                .background(Color(0xFFF5F5F5))
                .padding(16.dp),
            textStyle = TextStyle(fontSize = 16.sp),
            decorationBox = { innerTextField ->
                if (suggestedSnacks.isEmpty()) Text("Enter suggested snacks")
                innerTextField()
            }
        )
    }
}


@Composable
fun AddCocktailScreen(
    ingredientsList: List<Ingredient>,
    onSaveClick: (CocktailFormState) -> Unit
) {
    CocktailFormScreen(
        title = "Add Recipe",
        initialFormState = CocktailFormState(),
        ingredientsList = ingredientsList,
        onSaveClick = onSaveClick
    )
}

@Composable
fun EditCocktailScreen(
    existingCocktail: Cocktail,
    ingredientsList: List<Ingredient>,
    onSaveClick: (CocktailFormState) -> Unit
) {
    val initialFormState = CocktailFormState(
        id = existingCocktail.id,
        name = existingCocktail.name,
        ingredients = existingCocktail.ingredients.toMutableList(),
        instructions = existingCocktail.instructions,
        suggestedSnacks = existingCocktail.suggestedSnacks,
        imageResourceId = existingCocktail.imageResourceId
    )

    CocktailFormScreen(
        title = "Edit Recipe",
        initialFormState = initialFormState,
        ingredientsList = ingredientsList,
        onSaveClick = onSaveClick
    )
}



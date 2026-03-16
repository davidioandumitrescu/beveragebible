# Beverage Bible

The Beverage Bible App is designed for bartenders and cocktail enthusiasts to manage and explore drink recipes. It allows users to create, view, edit, and delete cocktail recipes, with details like ingredients, preparation instructions, a photo of the cocktail, flavor profile, and an optional suggested snack. Users can also search for recipes using various filters, such as ingredient type, flavor profile, or cocktail name, making it easy to find the perfect drink.

Some features are accessible offline (like adding new recipes and viewing saved ones), while others require an internet connection for server synchronization (for example, editing a recipe or deleting it).


## Domain Details

### User

- **id**: Unique identifier for each user.
- **username**: The user's login name.
- **password**: The password of the user, encrypted.
- **isAdmin**: A boolean value that determines if a user is an admin or not.

### Cocktail

- **id**: Unique identifier for each cocktail.
- **name**: The name of the cocktail (e.g., "Margarita").
- **photo**: A path for the image of the cocktail.
- **ingredients**: A list of tuples, where each tuple contains:
  - **ingredientId**: The ID of the ingredient (e.g., "1" for Lime Juice).
  - **quantity**: The amount of the ingredient needed (e.g., "1 oz" or "2 cups").
- **instructions**: Step-by-step instructions for making the cocktail.
- **flavorProfile**: A description of the taste (e.g., sweet, sour, salty, bitter, or neutral).
- **suggestedSnack**: An optional recommended snack pairing (e.g., "Cheese Plate").
- **userId**: The User ID of the user who created the cocktail, linking it to the User entity.

### Ingredient

- **id**: Unique identifier for each ingredient.
- **name**: The name of the ingredient (e.g., "Lime Juice").
- **alcoholContent**: The alcohol content percentage, if applicable.
- **details**: Optional additional information about the ingredient.



## CRUD Details

### Create

- **User**: 
  - **Online**: Users can register by providing a unique username and password, which will be encrypted.
  - **Offline**: No new users can be created.

- **Cocktail**: 
  - **Online**: Users can create new cocktail recipes by filling out the required fields: name, photo, ingredients, instructions, flavor profile, and suggested snack.
  - **Offline**: New cocktails will be saved locally and synchronized with the server when the device is back online.

- **Ingredient**: 
  - **Online**: Users can add new ingredients to the database, including name, alcohol content, and details.
  - **Offline**: Users can add ingredients while offline.

### Read

- **User**: 
  - **Online**: Users can view their profile details, including username and admin status.
  - **Offline**: Users can view their profile details stored locally.

- **Cocktail**: 
  - **Online**: Users can view a list of all cocktail recipes, filtering by ingredient type, flavor profile, or cocktail name. Detailed information includes ingredients, instructions, and suggested snack.
  - **Offline**: Users can view their saved cocktails but will be notified if the server is down.

- **Ingredient**: 
  - **Online**: Users can view the list of all available ingredients along with their details.
  - **Offline**: Users can view locally stored ingredients.

### Update

- **User**: 
  - **Online**: Users can update their profile information, such as username or password (re-encryption of the password occurs).
  - **Offline**: Users cannot update their profile information.

- **Cocktail**: 
  - **Online**: Users can modify existing cocktail recipes, including name, photo, ingredients, instructions, flavor profile, and suggested snack.
  - **Offline**: Users can update cocktail recipe locally and they will be synced wehn reconnected to the server.

- **Ingredient**: 
  - **Online**: Users can edit details of existing ingredients, including name, alcohol content, and additional information.
  - **Offline**: Users can update ingredient details locally and they will be synced when reconnected to the server.

### Delete

- **User**: 
  - **Online**: Users can delete their accounts, removing all associated data.
  - **Offline**: Users cannot delete their accounts.

- **Cocktail**: 
  - **Online**: Users can delete their cocktail recipes from the list.
  - **Offline**: Users cannot delete cocktail recipes.

- **Ingredient**: 
  - **Online**: Users can delete ingredients from the ingredient database.
  - **Offline**: Users cannot delete ingredients.

## Persistence Details

### Local Database

- **Create Operations**: 
  - Users, cocktails, and ingredients created while offline are saved locally.

- **Read Operations**: 
  - Users can access their locally stored data, including profiles, cocktails, and ingredients.

- **Update and Delete Operations**: 
  - Updates or delete operations to users, cocktails, or ingredients cannot be made while offline.


### Server Synchronization

- **Create Operations**: 
  - New users, cocktails, and ingredients created offline are synchronized with the server when online.

- **Read Operations**: 
  - The app fetches the latest data from the server upon reconnection to update the local database.

- **Update AND Delete Operations**: 
  - Updates or delete operations to users, cocktails, or ingredients are only processed when online.




# Beverage Bible 🍹

A full-stack cocktail management app built as a native vs. cross-platform comparison study. The same application was implemented twice — once natively in **Kotlin/Jetpack Compose** for Android, and once cross-platform in **Flutter/Dart** — both backed by a shared **Node.js + SQLite + Socket.IO** server.

---

## Overview

Beverage Bible lets users browse, add, edit, and delete cocktail recipes along with their ingredients. The Flutter version features an **offline-first architecture** with automatic background sync — the app works fully without a server connection and queues any changes made offline, flushing them to the server once connectivity is restored.

---

## Architecture

```
┌─────────────────────────┐     ┌──────────────────────────┐
│   Flutter App (Dart)    │     │  Android App (Kotlin)    │
│  - Provider state mgmt  │     │  - Jetpack Compose UI    │
│  - SQLite (sqflite)     │     │  - Repository pattern    │
│  - Offline sync queue   │     │  - Mock data layer       │
└────────────┬────────────┘     └────────────┬─────────────┘
             │  HTTP REST                     │  HTTP REST
             ▼                               ▼
     ┌───────────────────────────────────────────┐
     │         Node.js + Express Server          │
     │  - REST API (cocktails + ingredients)     │
     │  - Socket.IO real-time event broadcast    │
     │  - SQLite database (better-sqlite3)       │
     └───────────────────────────────────────────┘
```

---

## Features

### Flutter App (Cross-platform)
- 📋 **Browse cocktails** — scrollable list with image thumbnails, name, and flavour tags
- ➕ **Add cocktails** — form with ingredient multi-select dropdown, instructions, flavours, and snack pairing
- ✏️ **Edit & delete** — full CRUD from cocktail detail screen
- 📴 **Offline-first** — reads/writes to local SQLite when server is unavailable; queues mutations for later sync
- 🔄 **Auto-sync** — background timer polls server every 5 seconds; flushes queued operations when back online
- 🖼️ **Image assets** — pre-loaded cocktail images (Mojito, Margarita, Old Fashioned, and more)

### Kotlin/Android App (Native)
- Full CRUD for cocktails and ingredients
- Jetpack Compose UI with custom theming
- Repository pattern with mock data layer
- Ingredient dropdown selection on cocktail form

### Node.js Backend
- **REST API** — full CRUD endpoints for `/cocktails` and `/ingredients`
- **Socket.IO** — real-time events broadcast to all connected clients on create, update, and delete
- **SQLite** — lightweight embedded database, no external DB required
- **Relational data** — `cocktail_ingredients` join table linking cocktails to ingredients

---

## Tech Stack

| Layer | Flutter Version | Kotlin Version | Backend |
|---|---|---|---|
| Language | Dart | Kotlin | JavaScript (Node.js) |
| UI Framework | Flutter/Material | Jetpack Compose | — |
| State Management | Provider (ChangeNotifier) | — | — |
| Local DB | sqflite (SQLite) | — | — |
| Remote DB | — | — | SQLite (better-sqlite3) |
| Networking | http package | Retrofit-style HTTP | Express.js |
| Real-time | Socket.IO client | — | Socket.IO server |
| Persistence | shared_preferences | — | — |

---

## Project Structure

```
BeverageBible/
├── native/
│   └── BeverageBible/              # Kotlin/Android app
│       └── app/src/main/
│           ├── java/com/example/beveragebible/
│           │   ├── MainActivity.kt
│           │   ├── data/
│           │   │   ├── CocktailRepo.kt
│           │   │   └── MockData.kt
│           │   ├── models/
│           │   │   ├── Cocktail.kt
│           │   │   ├── Ingredient.kt
│           │   │   └── User.kt
│           │   └── ui/pages/
│           │       ├── CocktailListScreen.kt
│           │       ├── CocktailDetailScreen.kt
│           │       ├── CocktailFormScreen.kt
│           │       └── IngredientDropDownMenu.kt
│           └── res/drawable/       # Cocktail images
│
├── non-native/
│   ├── beverage_bible2/            # Flutter app
│   │   └── lib/
│   │       ├── main.dart
│   │       ├── models/
│   │       │   ├── cocktail.dart
│   │       │   └── ingredient.dart
│   │       ├── providers/
│   │       │   └── cocktail_provider.dart   # Offline sync logic lives here
│   │       ├── helper/
│   │       │   ├── DatabaseHelper.dart      # Local SQLite
│   │       │   └── OnlineDatabaseHelper.dart # REST API client
│   │       └── screens/
│   │           ├── cocktail_list_screen.dart
│   │           ├── cocktail_detail_screen.dart
│   │           ├── add_cocktail_screen.dart
│   │           └── edit_cocktail_screen.dart
│   │
│   └── node_server/                # Shared backend
│       ├── server.js               # Express + Socket.IO setup
│       ├── controllers/
│       │   ├── cocktailController.js
│       │   └── ingredientsController.js
│       ├── models/
│       │   ├── cocktails.js
│       │   ├── ingredients.js
│       │   └── db.js
│       ├── routes/
│       │   ├── cocktailRoutes.js
│       │   └── ingredientRoutes.js
│       └── database/
│           └── initialize.js       # DB schema + seed
```

---

## Getting Started

### Backend (Node.js Server)

```bash
cd non-native/node_server
npm install
node server.js
# Server starts on http://localhost:3000
```

### Flutter App

```bash
cd non-native/beverage_bible2
flutter pub get
flutter run
```

> **Note:** Update the `baseUrl` in `lib/helper/OnlineDatabaseHelper.dart` and `lib/providers/cocktail_provider.dart` to point to your server's IP address before running on a physical device.

### Kotlin/Android App

Open `native/BeverageBible/` in Android Studio and run on an emulator or device.

---

## Offline Sync — How It Works

The Flutter app implements an **offline-first sync queue** pattern:

1. On every operation (add/update/delete), the app **always writes to local SQLite first**
2. It then checks if the server is reachable (500ms timeout ping to `/test`)
3. If online → immediately mirrors the operation to the server via REST
4. If offline → adds the operation to an in-memory `_syncQueue`
5. A **background timer** runs every 5 seconds, checking connectivity and flushing any queued operations when the server becomes available

```dart
// Simplified from cocktail_provider.dart
Future<void> addCocktail(Cocktail cocktail) async {
  await DatabaseHelper().insertCocktail(cocktail);   // always write locally
  if (await isServerAvailable()) {
    await OnlineDatabaseHelper().addCocktail(cocktail);
  } else {
    _syncQueue.add({'action': 'add', 'cocktail': cocktail});
  }
  notifyListeners();
}
```

---

## API Reference

### Cocktails
| Method | Endpoint | Description |
|---|---|---|
| GET | `/cocktails` | Get all cocktails (with ingredient IDs) |
| GET | `/cocktails/:id` | Get cocktail by ID |
| POST | `/cocktails` | Create cocktail |
| PUT | `/cocktails/:id` | Update cocktail |
| DELETE | `/cocktails/:id` | Delete cocktail |
| GET | `/cocktails/ingredients/:id` | Get ingredients for a cocktail |

### Ingredients
| Method | Endpoint | Description |
|---|---|---|
| GET | `/ingredients` | Get all ingredients |
| POST | `/ingredients` | Create ingredient |
| PUT | `/ingredients/:id` | Update ingredient |
| DELETE | `/ingredients/:id` | Delete ingredient |

### Socket.IO Events
| Event | Payload | Trigger |
|---|---|---|
| `cocktailCreated` | Cocktail object | New cocktail added |
| `cocktailUpdated` | Cocktail object | Cocktail edited |
| `cocktailDeleted` | Cocktail ID (int) | Cocktail removed |

---

## Known Limitations & Future Improvements

- [ ] Server IP is hardcoded — should be configurable via environment or settings screen
- [ ] Sync queue is in-memory only — lost on app restart if offline session is long
- [ ] No conflict resolution for simultaneous edits from multiple clients
- [ ] Kotlin version currently uses mock data only (not connected to Node.js backend)
- [ ] No user authentication

---

## Author
**David-Ioan Dumitrescu** 

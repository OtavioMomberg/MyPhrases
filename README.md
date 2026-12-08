# FavoritePhrases

## Objective

Build a mobile application that the user can save its favorite phrases,
see them in a simple way and organize them into some categories to make easier to find it

## Features

- Add a new phrase
- Update a phrase
- Delete a phrase
- Set phrase as Favorite
- Filter phrases by Favorite
- Filter phrases by Feeling
- Sort one random phrase

## Initial Packages

- sqflite
- path
- flutter_launcher_icons
- swap_navigation
- custom_feedback

## Database

- SQLite

- "database.dart"

- Singleton Pattern will be used 

```dart 
final class AppDatabase._() {
  Database? _db;

  static final _instance = AppDatabase._();
  factory instance() => _instance;

  Future<Database> get database async {
    if (_db != null) { return _db!; }
    _db = await _createDatabase();
    return _db!;
  }

  Future<Database> _createDatabase() async {
    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, "favorite_phrases.db");
    final database = await openDatabase(
      databasePath,
      version: 1,
      onConfigure: (db) async {
        await db.execute("PRAGMA foreign_keys = ON");
      },
      onCreate: (db, version) async {
        await db.execute(feelingsTable);
        await db.execute(phrasesTable);
        await db.execute(amountPhrasesTable);

        // a transaction will run a initial seed for feelings table and amount_phrases table
      },
    );
    return database;
  }
}
```

## Tables

- "tables.dart"

- Required to be possible use FOREIGN KEY

```dart 
onConfigure: (db) async {
    await db.execute("PRAGMA foreign_keys = ON");
},
```

1. 
CREATE TABLE IF NOT EXISTS phrases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    phrase TEXT NOT NULL,
    source TEXT NOT NULL,
    is_favorite INTEGER NOT NULL DEFAULT 0,
    created_at TEXT NOT NULL,
    feeling_fk INTEGER DEFAULT 1 REFERENCES feelings(id)
)

- Data source: "feelings_source.dart"

2. 
CREATE TABLE IF NOT EXISTS feelings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    feeling TEXT UNIQUE NOT NULL
)

## SQL Actions

- Table phrases:
    - Select all registers
    - Select registers by feeling
    - Select registers where is_favorite is = 1
    - Select one register randomly
    - Insert one register
    - Update one register
    - Delete one register

- Table feelings:
    - Select all registers
    - Insert one register

## DATA MODELS

- "phrase.dart"
- Phrase:
    - int? id
    - String phrase
    - String source
    - String feeling
    - bool isFavorite

- "feeling.dart"
- Feeling:
    - int id
    - String feeling

## Available Feelings

- "feelings_source.dart"

- Neutro
- Amor
- Felicidade
- Calma
- Saudade
- Tristeza

## Visual Identity

- "app_themes.dart"

- Background Color:
    - Gradient with 3 shades of white to give more emphasis in the card itself

Each phrase will be displayed in a Card in the center of the screen

- "phrase_card.dart"

- Card Information:
    - phrase in the center
    - source bellow
    - favorite button
    - Edit and Delete options in a row at the bottom
    - Color according to the feeling

- White gradient:

```dart
LinearGradient(
    begin: .topCenter,
    end: .bottomCenter,
    colors: const [
        Color.fromARGB(255, 240, 240, 255),
        Color.fromARGB(255, 228, 228, 237),
        Color.fromARGB(255, 206, 206, 207),
    ],
),
```

- The logic "feelings_source.dart"
- The colors "app_colors.dart"

- Color for each feeling:
    - Amor => Red
    - Felicidade => Yellow
    - Calma => Green
    - Saudade => Orange
    - Tristeza => Blue
    - Neutro => Grey

- Font Color for each feeling:
    - Amor => White
    - Felicidade => Dark Grey
    - Calma => White Greyish
    - Saudade => Smooth Black
    - Tristeza => White Greyish
    - Neutro => Smooth Black  

- Font Family:
    - ChelseaMarket

- "favorite_button.dart"

- Favorite Button:
    - Circular Shape
    - if is_favorite == 1 ? White background : Gray background
    - Heart in the center
    - Click once "Favorite", if click again "Unfavorite"

- "button.dart"

- Base Button:
    - Receive a Label
    - Receive a Icon
    - Receive a Function
    - Surrounded with a rounded border
    - Background color = card background
    - Font color = card font color
    - Icon Color = card font color

- Edit Button:
    - Base Button
    - Pencil Icon
    - Text = "Editar"
    - When clicked opens a screen with phrase information to update

- Delete Button:
    - Base Button
    - Trash Can Icon
    - Text = "Excluir"
    - When clicked a confirmation dialog opens before the action completes

## Folder Structure

```text
lib/
├── core/
│   ├── constants/
├── ├── ├── routes/
│   ├── └── themes/
│   ├── exports/
│   └── utils/
│
├── data/
│   ├── database/
│   └── models/
│
├── services/
│
├── shared/
│   └── widgets/
│
├── ui/
│   ├── screens/
│   └── widgets/
│
└── main.dart
```

## App Navigation

- HomeScreen: 
    - Sort a random phrase
    - White gradient
    - PhraseCard in the center

- AddPhraseScreen:
    - White gradient
    - Fields to add a new phrase

- ExpandedCardScreen:
    - White gradient
    - PhraseCard in the center

- FilterFeelingScreen:
    - White gradient
    - Field to filter phrases by Feelings
    - List with the fields filtered 
    - Each item in the list is "clickable", 
    so if clicked open "ExpandedCardScreen" to see only this card

- FavoritePhrasesScreen:
    - White gradient
    - All favorited phrases in a list
    - Each item in the list is "clickable", 
    so if clicked open "ExpandedCardScreen" to see only this card

Swap Movements:

- Up: Call AddPhraseScreen

- Right: Call HomeScreen with a new phrase

- Down: Call FilterFeelingScreen

- Left: Call FavoritePhrasesScreen

## Assets
- fonts/ChelseaMarket
- Images/logo
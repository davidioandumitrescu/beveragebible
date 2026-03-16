const sqlite3 = require('sqlite3').verbose();
const path = require('path');

const dbPath = path.resolve(__dirname, 'database.sqlite');

// Initialize the database
const db = new sqlite3.Database(dbPath, (err) => {
    if (err) {
        console.error('Error opening database:', err.message);
        return;
    }

    console.log('Connected to SQLite database.');

    db.serialize(() => {
        // Create tables
        db.run(`CREATE TABLE IF NOT EXISTS cocktails (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            instructions TEXT,
            flavors TEXT,
            suggestedSnack TEXT,
            image TEXT
        )`);

        db.run(`CREATE TABLE IF NOT EXISTS ingredients (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            alcoholContent INTEGER,
            details TEXT
        )`);

        db.run(`CREATE TABLE IF NOT EXISTS cocktail_ingredients (
            cocktail_id INTEGER NOT NULL,
            ingredient_id INTEGER NOT NULL,
            PRIMARY KEY (cocktail_id, ingredient_id),
            FOREIGN KEY (cocktail_id) REFERENCES cocktails(id),
            FOREIGN KEY (ingredient_id) REFERENCES ingredients(id)
        )`);

        console.log('Database schema created.');

        // Insert ingredients
        db.run(`INSERT INTO ingredients (name, alcoholContent, details) VALUES 
            ('Water', 0, 'A clear liquid essential for life'),
            ('Vodka', 40, 'A clear distilled alcoholic beverage'),
            ('Gin', 40, 'A clear distilled alcoholic beverage'),
            ('Rum', 40, 'A clear distilled alcoholic beverage'),
            ('Tequila', 40, 'A clear distilled alcoholic beverage'),
            ('Whiskey', 40, 'A clear distilled alcoholic beverage'),
            ('Bourbon', 40, 'A clear distilled alcoholic beverage'),
            ('Scotch', 40, 'A clear distilled alcoholic beverage'),
            ('Brandy', 40, 'A clear distilled alcoholic beverage'),
            ('Cognac', 40, 'A clear distilled alcoholic beverage'),
            ('Mint Leaves', 0, 'Aromatic leaves used in many cocktails'),
            ('Simple Syrup', 0, 'A sweet syrup made from sugar and water'),
            ('Lime Juice', 0, 'Freshly squeezed lime juice'),
            ('Lemon Juice', 0, 'Freshly squeezed lemon juice'),
            ('Orange Juice', 0, 'Freshly squeezed orange juice'),
            ('Cranberry Juice', 0, 'Sweetened cranberry juice'),
            ('Ginger Beer', 0, 'A carbonated ginger beverage'),
            ('Club Soda', 0, 'A carbonated water'),
            ('Triple Sec', 40, 'An orange-flavored liqueur');`,
            (err) => {
                if (err) {
                    console.error('Error inserting ingredients:', err.message);
                } else {
                    console.log('Ingredients inserted.');
                }
            });

        // Insert cocktails
        db.run(`INSERT INTO cocktails (name, instructions, flavors, suggestedSnack, image) VALUES 
            ('Mojito', 'Muddle mint leaves and simple syrup in a glass. Add lime juice and rum. Fill glass with ice and top with club soda. Garnish with mint leaves.', 'Sour,Refreshing', 'Tortilla chips and salsa', 'lib/assets/images/mojito.jpeg'),
            ('Margarita', 'Rub the rim of the glass with a lime wedge and dip in salt. Shake all ingredients with ice and strain into the glass.', 'Sour,Refreshing', 'Tortilla chips and salsa', 'lib/assets/images/margarita.jpg'),
            ('Cosmopolitan', 'Shake all ingredients with ice and strain into a chilled glass.', 'Sour,Refreshing', 'Tortilla chips and salsa', 'lib/assets/images/cosmopolitan.jpg'),
            ('Old Fashioned', 'Muddle sugar and bitters in a glass. Add whiskey and ice. Stir until chilled.', 'Bitter,Strong', 'Tortilla chips and salsa', 'lib/assets/images/old_fashioned.jpg'),
            ('Mai Tai', 'Shake all ingredients with ice and strain into a glass.', 'Sour,Refreshing', 'Tortilla chips and salsa', 'lib/assets/images/mai_tai.jpg'),
            ('Martini', 'Stir all ingredients with ice and strain into a glass.', 'Strong,Refreshing', 'Tortilla chips and salsa', 'lib/assets/images/martini.jpg'),
            ('Whiskey Sour', 'Shake all ingredients with ice and strain into a glass.', 'Sour,Strong', 'Tortilla chips and salsa', 'lib/assets/images/whiskey_sour.jpg');`,
            (err) => {
                if (err) {
                    console.error('Error inserting cocktails:', err.message);
                } else {
                    console.log('Cocktails inserted.');
                }
            });

        // Insert cocktail_ingredients
        db.run(`INSERT INTO cocktail_ingredients (cocktail_id, ingredient_id) VALUES 
            (1, 1), (1, 10), (1, 11), (1, 12), (1, 17),
            (2, 4), (2, 10), (2, 11), (2, 12), (2, 17),
            (3, 1), (3, 11), (3, 12), (3, 13), (3, 15),
            (4, 5), (4, 11), (4, 18),
            (5, 3), (5, 4), (5, 11), (5, 12), (5, 13),
            (6, 2), (6, 11), (6, 18),
            (7, 5), (7, 11), (7, 12), (7, 13);`,
            (err) => {
                if (err) {
                    console.error('Error inserting cocktail ingredients:', err.message);
                } else {
                    console.log('Cocktail ingredients inserted.');
                }
            });
    });
});

module.exports = db;

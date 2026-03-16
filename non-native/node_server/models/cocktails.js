const db = require('./db');


exports.getAll = () => {
    return new Promise((resolve, reject) => {
        // Fetch all cocktails
        db.all('SELECT * FROM cocktails', [], (err, cocktails) => {
            if (err) {
                reject(err);
                return;
            }

            // If no cocktails are found, resolve with an empty array
            if (!cocktails.length) {
                resolve([]);
                return;
            }

            // Fetch ingredients for each cocktail
            const cocktailPromises = cocktails.map(cocktail => {
                return new Promise((resolve, reject) => {
                    db.all(
                        `SELECT ingredients.id
                         FROM ingredients 
                         JOIN cocktail_ingredients 
                         ON ingredients.id = cocktail_ingredients.ingredient_id 
                         WHERE cocktail_ingredients.cocktail_id = ?`,
                        [cocktail.id],
                        (err, ingredientIds) => {
                            if (err) {
                                reject(err);
                            } else {
                                
                                cocktail.ingredientIds = ingredientIds.map( ingredientIds=> ingredientIds.id);
                                resolve(cocktail);
                            }
                        }
                    );
                });
            });

            // Wait for all cocktail ingredient queries to complete
            Promise.all(cocktailPromises)
                .then(resolve)
                .catch(reject);
        });
    });
};

exports.getById = (id) => {
    return new Promise((resolve, reject) => {
        db.get('SELECT * FROM cocktails WHERE id = ?', [id], (err, row) => {
            if (err) reject(err);
            else resolve(row);
        });
    });
};

exports.create = (name, ingredientIds, instructions, flavors, suggestedSnack, image) => {
    return new Promise((resolve, reject) => {
        db.run(
            'INSERT INTO cocktails (name, instructions, flavors, suggestedSnack, image) VALUES (?, ?, ?, ?, ?)',
            [name, instructions, flavors, suggestedSnack, image],
            function (err) {
                if (err) reject(err);
                else resolve({
                    id: this.lastID,
                    name,
                    instructions,
                    flavors,
                    suggestedSnack,
                    image
                });
            
            }
        );

        console.log(ingredientIds);
        ingredientIds.forEach(ingredientId => {
            db.run(
                'INSERT INTO cocktail_ingredients (cocktail_id, ingredient_id) VALUES (?, ?)',
                [this.lastID, ingredientId],
                function (err) {
                    if (err) reject(err);
                }
            );
        });
    });
};


exports.delete = (id) => {
    return new Promise((resolve, reject) => {
        db.run('DELETE FROM cocktails WHERE id = ?', [id], function (err) {
            if (err) reject(err);
            else resolve({changes: this.changes});
        });

        db.run('DELETE FROM cocktail_ingredients WHERE cocktail_id = ?', [id], function (err) {
            if (err) reject(err);
       });
    });
};

exports.update = (id,name, ingredientIds, instructions, flavors, suggestedSnack, image) => {
    return new Promise((resolve, reject) => {
        db.run(
            'UPDATE cocktails SET name = ?, instructions = ?, flavors = ?, suggestedSnack = ?, image = ? WHERE id = ?',
            [name, instructions, flavors, suggestedSnack, image,id],
            function (err) {
                if (err) reject(err);
                else resolve({
                    id,
                    name,
                    instructions,
                    flavors,
                    suggestedSnack,
                    image,
                    changes: this.changes
                });
            }
        );
        

        db.run('DELETE FROM cocktail_ingredients WHERE cocktail_id = ?', [id], function (err) {
            if (err) reject(err);
        });

        console.log(ingredientIds);
        ingredientIds.forEach(ingredientId => {
            db.run(
                'INSERT INTO cocktail_ingredients (cocktail_id, ingredient_id) VALUES (?, ?)',
                [id, ingredientId],
                function (err) {
                    if (err) reject(err);
                }
            );
        });

    });

};

exports.getIngredientsForCocktail = (id) => {
    return new Promise((resolve, reject) => {
        db.all('SELECT ci.ingredient_id FROM ingredients i JOIN cocktail_ingredients ci ON i.id = ci.ingredient_id WHERE ci.cocktail_id = ?', [id], (err, rows) => {
            if (err) reject(err);
            else resolve(rows);
        });
    });
}

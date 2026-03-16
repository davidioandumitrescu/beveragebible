const cocktailsModel = require('../models/cocktails');

exports.getAll = async (req, res) => {
    try {
        const cocktails = await cocktailsModel.getAll();
        res.json(cocktails);
        console.log('Cocktails fetched');
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to fetch cocktails' });
    }
};

exports.getById = async (req, res) => {
    try {
        const cocktail = await cocktailsModel.getById(req.params.id);
        if (cocktail) {
            res.json(cocktail);
            console.log('Cocktail fetched with id ' + req.params.id);
        } else {
            console.log('Ccktail not found' + req.params.id);
            res.status(404).json({ error: 'Cocktail not found' });
        }
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to fetch cocktail' });
    }
}
//TODO
exports.create = async (req, res, io) => {
    const {name, ingredientIds, instructions, flavors, suggestedSnack, image} = req.body;
    try {
        const cocktail = await cocktailsModel.create(name, ingredientIds, instructions, flavors, suggestedSnack, image);
        res.status(201).json(cocktail);
        io.emit('cocktailCreated', cocktail);
        console.log('Cocktail created with id ' + cocktail.id);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to create cocktail' });
    }
};
//TODO
exports.delete = async (req, res, io) => {
    try {
        const result = await cocktailsModel.delete(req.params.id);
        if (result.changes > 0) {
            res.json({ success: true });
            const cocktailId = parseInt(req.params.id, 10);
            io.emit('cocktailDeleted', cocktailId);
            console.log('Cocktail with id ' + req.params.id + ' deleted');
        } else {
            res.status(404).json({ error: 'Cocktail not found ' + req.params.id });
            console.log('Cocktail not found ' + req.params.id);
        }
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to delete cocktail' });
    }
};
//TODO
exports.update = async (req, res, io) => {
    const { name, ingredientIds, instructions, flavors, suggestedSnack, image } = req.body;
    try {
        const result = await cocktailsModel.update(req.params.id, name, ingredientIds, instructions, flavors, suggestedSnack, image); //mica intrebare
        if (result.changes > 0) {
            const cocktail = await cocktailsModel.getById(req.params.id);
            res.json(cocktail);
            io.emit('cocktailUpdated', cocktail);
            console.log('Cocktail with id ' + req.params.id + ' updated');
        } else {
            res.status(404).json({ error: 'Cocktail not found' });
            console.log('Cocktail not found ' + req.params.id);
        }
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to update cocktail' });
    }
};

exports.getIngrediendsForCocktail = async (req, res) => {
    try {
        const ingredients = await cocktailsModel.getIngredientsForCocktail(req.params.id);
        res.json(ingredients);
        console.log('Ingredients fetched for cocktail with id ' + req.params.id);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to fetch ingredients for cocktail' });
    }
}


const ingredisModel = require('../models/ingredients');

exports.getAll = async (req, res) => {
    try {
        const ingredients = await ingredisModel.getAll();
        res.json(ingredients);
        console.log('Ingredients fetched');
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to fetch ingredients' });
    }
}

exports.getById = async (req, res) => {
    try {
        const ingredient = await ingredisModel.getById(req.params.id);
        if (ingredient) {
            res.json(ingredient);
            console.log('Ingredient fetched with id ' + req.params.id);
        } else {
            console.log('Ingredient not found' + req.params.id);
            res.status(404).json({ error: 'Ingredient not found' });
        }
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to fetch ingredient' });
    }
}

exports.create = async (req, res) => {
    const {name, alcoholContent, details} = req.body;
    try {
        const ingredient = await ingredisModel.create(name, alcoholContent, details);
        res.status(201).json(ingredient);
        console.log('Ingredient created with id ' + ingredient.id);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to create ingredient' });
    }
}

exports.delete = async (req, res) => {
    try {
        const result = await ingredisModel.delete(req.params.id);
        if (result.changes > 0) {
            res.json({ success: true });
            console.log('Ingredient with id ' + req.params.id + ' deleted');
        } else {
            res.status(404).json({ error: 'Ingredient not found ' + req.params.id });
            console.log('Ingredient not found ' + req.params.id);
        }
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to delete ingredient' });
    }
}

exports.update = async (req, res) => {
    const {name, alcoholContent, details} = req.body;
    try {
        const ingredient = await ingredisModel.update(req.params.id, name, alcoholContent, details);
        if (ingredient) {
            res.json(ingredient);
            console.log('Ingredient updated with id ' + ingredient.id);
        } else {
            res.status(404).json({ error: 'Ingredient not found ' + req.params.id });
            console.log('Ingredient not found ' + req.params.id);
        }
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to update ingredient' });
    }
}
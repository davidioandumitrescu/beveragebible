const express = require('express');
const router = express.Router();
const cocktailController = require('../controllers/cocktailController');
module.exports = (io) => {
    router.get('/', cocktailController.getAll);
    router.get('/ingredients/:id', cocktailController.getIngrediendsForCocktail);
    router.get('/:id', cocktailController.getById);
    router.post('/', (req, res) => cocktailController.create(req, res, io));
    router.put('/:id', (req, res) => cocktailController.update(req, res, io));
    router.delete('/:id', (req, res) => cocktailController.delete(req, res, io));

    return router;
}
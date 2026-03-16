const express = require('express');
const router = express.Router();
const ingredientController = require('../controllers/ingredientsController');

module.exports = (io) => {
    router.get('/', ingredientController.getAll);
    router.get('/:id', ingredientController.getById);
    router.post('/', (req, res) => ingredientController.create(req, res, io));
    router.put('/:id', (req, res) => ingredientController.update(req, res, io));
    router.delete('/:id', (req, res) => ingredientController.delete(req, res, io));

    return router;
}
// routes/tasks.js
const express = require('express');
const router = express.Router();
const Task = require('../models/Task');
const { Op } = require('sequelize');

// GET toutes les tâches
router.get('/', async (req, res) => {
  try {
    const tasks = await Task.findAll({
      order: [['created_at', 'DESC']]
    });
    res.json(tasks);
  } catch (error) {
    console.error('Erreur GET /:', error);
    res.status(500).json({ 
      message: 'Erreur lors de la récupération des tâches',
      error: error.message 
    });
  }
});

// GET une tâche spécifique
router.get('/:id', async (req, res) => {
  try {
    const task = await Task.findByPk(req.params.id);
    
    if (!task) {
      return res.status(404).json({ message: 'Tâche non trouvée' });
    }
    
    res.json(task);
  } catch (error) {
    console.error('Erreur GET /:id:', error);
    res.status(500).json({ 
      message: 'Erreur lors de la récupération de la tâche',
      error: error.message 
    });
  }
});

// POST créer une nouvelle tâche
router.post('/', async (req, res) => {
  try {
    const { title, description, priority, dueDate } = req.body;
    
    // Validation
    if (!title) {
      return res.status(400).json({ message: 'Le titre est requis' });
    }
    
    const task = await Task.create({
      title,
      description,
      priority: priority || 'medium',
      dueDate: dueDate || null
    });
    
    res.status(201).json(task);
  } catch (error) {
    console.error('Erreur POST /:', error);
    
    // Gestion des erreurs de validation
    if (error.name === 'SequelizeValidationError') {
      return res.status(400).json({ 
        message: 'Erreur de validation',
        errors: error.errors.map(e => e.message)
      });
    }
    
    res.status(500).json({ 
      message: 'Erreur lors de la création de la tâche',
      error: error.message 
    });
  }
});

// PUT mettre à jour une tâche
router.put('/:id', async (req, res) => {
  try {
    const task = await Task.findByPk(req.params.id);
    
    if (!task) {
      return res.status(404).json({ message: 'Tâche non trouvée' });
    }
    
    const { title, description, completed, priority, dueDate } = req.body;
    
    // Mise à jour des champs
    await task.update({
      title: title || task.title,
      description: description !== undefined ? description : task.description,
      completed: completed !== undefined ? completed : task.completed,
      priority: priority || task.priority,
      dueDate: dueDate !== undefined ? dueDate : task.dueDate
    });
    
    res.json(task);
  } catch (error) {
    console.error('Erreur PUT /:id:', error);
    
    if (error.name === 'SequelizeValidationError') {
      return res.status(400).json({ 
        message: 'Erreur de validation',
        errors: error.errors.map(e => e.message)
      });
    }
    
    res.status(500).json({ 
      message: 'Erreur lors de la mise à jour de la tâche',
      error: error.message 
    });
  }
});

// DELETE supprimer une tâche
router.delete('/:id', async (req, res) => {
  try {
    const task = await Task.findByPk(req.params.id);
    
    if (!task) {
      return res.status(404).json({ message: 'Tâche non trouvée' });
    }
    
    await task.destroy();
    res.json({ message: 'Tâche supprimée avec succès' });
  } catch (error) {
    console.error('Erreur DELETE /:id:', error);
    res.status(500).json({ 
      message: 'Erreur lors de la suppression de la tâche',
      error: error.message 
    });
  }
});

// GET statistiques
router.get('/stats/summary', async (req, res) => {
  try {
    const total = await Task.count();
    const completed = await Task.count({ where: { completed: true } });
    const pending = await Task.count({ where: { completed: false } });
    
    const byPriority = await Task.findAll({
      attributes: [
        'priority',
        [sequelize.fn('COUNT', sequelize.col('priority')), 'count']
      ],
      group: 'priority'
    });
    
    res.json({
      total,
      completed,
      pending,
      byPriority: byPriority.reduce((acc, item) => {
        acc[item.priority] = item.dataValues.count;
        return acc;
      }, {})
    });
  } catch (error) {
    console.error('Erreur GET /stats:', error);
    res.status(500).json({ message: error.message });
  }
});

module.exports = router;
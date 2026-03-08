// models/Task.js
const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Task = sequelize.define('Task', {
  id: {
    type: DataTypes.INTEGER,
    primaryKey: true,
    autoIncrement: true
  },
  title: {
    type: DataTypes.STRING(255),
    allowNull: false,
    validate: {
      notEmpty: { msg: 'Le titre ne peut pas être vide' },
      len: {
        args: [1, 255],
        msg: 'Le titre doit faire entre 1 et 255 caractères'
      }
    }
  },
  description: {
    type: DataTypes.TEXT,
    allowNull: true
  },
  completed: {
    type: DataTypes.BOOLEAN,
    defaultValue: false
  },
  priority: {
    type: DataTypes.ENUM('low', 'medium', 'high'),
    defaultValue: 'medium'
  },
  dueDate: {
    type: DataTypes.DATE,
    allowNull: true,
    field: 'due_date'
  }
}, {
  tableName: 'tasks',
  timestamps: true,
  underscored: true, // Utilise createdAt/updatedAt en snake_case
  createdAt: 'created_at',
  updatedAt: 'updated_at'
});

module.exports = Task;
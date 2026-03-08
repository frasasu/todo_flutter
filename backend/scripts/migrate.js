// scripts/migrate.js
const sequelize = require('../config/database');
const Task = require('../models/Task');

async function migrate() {
  try {
    // Tester la connexion
    await sequelize.authenticate();
    console.log('✅ Connexion à MySQL établie');

    // Synchroniser les modèles
    await sequelize.sync({ force: false }); // force: true supprime les tables existantes
    
    console.log('✅ Tables synchronisées');
    
    // Vérifier les tables
    const tables = await sequelize.getQueryInterface().showAllTables();
    console.log('📊 Tables dans la base:', tables.join(', '));
    
  } catch (error) {
    console.error('❌ Erreur migration:', error.message);
  } finally {
    await sequelize.close();
  }
}

migrate();
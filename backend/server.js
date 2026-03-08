// server.js
const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');
const bodyParser = require('body-parser');
const sequelize = require('./config/database');
const Task = require('./models/Task');

dotenv.config();

const app = express();

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// Connexion MySQL et synchronisation
async function initializeDatabase() {
  try {
    await sequelize.authenticate();
    console.log('✅ Connexion MySQL établie avec succès');
    
    // Synchroniser les modèles (créer les tables si elles n'existent pas)
    await sequelize.sync({ alter: true }); // alter: true met à jour les tables sans perdre les données
    console.log('✅ Modèles synchronisés avec MySQL');
    
    // Compter les tâches existantes
    const count = await Task.count();
    console.log(`📊 ${count} tâches dans la base de données`);
    
  } catch (error) {
    console.error('❌ Erreur MySQL:', error.message);
    console.log('\n🔧 Vérifiez que MySQL est démarré et que les identifiants sont corrects');
    process.exit(1);
  }
}

initializeDatabase();

// Routes
app.use('/api/tasks', require('./routes/tasks'));

// Route de base
app.get('/', (req, res) => {
  res.json({ 
    message: 'API Todo List - Backend Node.js avec MySQL',
    database: 'MySQL',
    status: 'OK'
  });
});

// Gestion des erreurs
app.use((err, req, res, next) => {
  console.error('❌ Erreur serveur:', err.stack);
  res.status(500).json({ 
    message: 'Quelque chose s\'est mal passé!',
    error: process.env.NODE_ENV === 'development' ? err.message : undefined
  });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`\n🚀 Serveur démarré sur http://localhost:${PORT}`);
  console.log(`📝 Documentation API: http://localhost:${PORT}/`);
  console.log(`📋 Endpoint: http://localhost:${PORT}/api/tasks\n`);
});
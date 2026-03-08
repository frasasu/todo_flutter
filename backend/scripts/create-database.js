// scripts/create-database.js
const mysql = require('mysql2/promise');
const dotenv = require('dotenv');

dotenv.config();

async function createDatabase() {
  const connection = await mysql.createConnection({
    host: process.env.DB_HOST,
    port: process.env.DB_PORT || 3306,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD
  });

  try {
    await connection.query(`CREATE DATABASE IF NOT EXISTS ${process.env.DB_NAME}`);
    console.log(`✅ Base de données '${process.env.DB_NAME}' créée ou existante`);
  } catch (error) {
    console.error('❌ Erreur création base de données:', error.message);
  } finally {
    await connection.end();
  }
}

createDatabase();
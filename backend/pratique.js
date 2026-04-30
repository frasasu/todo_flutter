const express = require('express')
const cors = require('cors')
const dotenv = require('dotenv')
const bodyParser = require('body-parser')
const sequelize = require('./config/database')
const Task = require('./models/Task')

dotenv.config()

const app = express()


app.use(cors())
app.use(bodyParser.json())
app.use(bodyParser.urlencoded({extended:true}))

async function initialDatabase(){
 try{
     await sequelize.authenticate();
     await sequelize.sync({alter:true});
 }catch(error){
    console.error("Erreur GET:/",error);
    process.exit(1);
 }
}

initialDatabase();

app.use('/api/tasks', require('./routes/tasks'));

app.get('/', (req, res) =>{
    res.status(201).json({
        message:'Home for Api restful.'
    })
});

app.use((err, req, res, next) =>{
    console.error('Erreur', err.stack);
    res.status(500).json({
        message:"Quelle que chose s'est mal passee.",
        error:err.message
    })
});


const PORT = process.env.PORT || PORT;

app.listen(PORT , ()=>{
    console.log(`DOCUMENTATION: https://localhost:${PORT}`);
})
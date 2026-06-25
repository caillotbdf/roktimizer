const { Client } = require('pg')

const client = new Client({
  connectionString: process.env.DATABASE_URL,
  ssl: { rejectUnauthorized: false },
  connectionTimeoutMillis: 8000,
})

console.log('Tentative de connexion...')
client.connect()
  .then(() => {
    console.log('✅ Connexion réussie !')
    return client.query('SELECT version()')
  })
  .then(res => {
    console.log('Version Postgres:', res.rows[0].version)
    client.end()
  })
  .catch(err => {
    console.error('❌ Erreur:', err.message)
    process.exit(1)
  })

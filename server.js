const express = require('express');

const cors = require('cors');

const bodyParser = require('body-parser');

const app = express();

const PORT = 3000;

app.use(cors());

app.use(bodyParser.json());

// GET request

app.get('/api/data', (req, res) => {

  res.json({ message: 'Hello from Node.js!' });

});

// POST request

app.post('/api/send', (req, res) => {

  const { name } = req.body;

  res.json({ message: `Hello, ${name}!` });

});

app.listen(PORT, () => {

  console.log(`Server running on http://localhost:${PORT}`);

});


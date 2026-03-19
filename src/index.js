const express = require('express');

const app = express();
const port = process.env.PORT || 3000;

app.get('/health', (req, res) => {
  res.json({
    status: 'ok',
    service: 'jr-devops-challenge',
    environment: process.env.NODE_ENV || 'development',
    version: '1.0.0'
  });
});

app.get('/', (req, res) => {
  res.send('Jr DevOps challenge app is running');
});

app.listen(port, () => {
  console.log(`Server listening on port ${port}`);
});

import express from 'express';

const app = express()
app.set('trust proxy', true);

const port = process.env.PORT || 3000

app.get('/', (req, res) => {
  res.json({
    message: "Hello from COntainer!!",
    service: 'hello-node',
    pod: process.env.POD_NAME || 'unknown',
    time: new Date().toISOString()
  })
})

app.get('/readyz', (req, res) => res.status(200).send('ready') )
app.get('/healthz', (req, res) => res.status(200).send('ok') )

app.listen(port, () => {
  console.log(`Server is running on port http://localhost:${port}`);
})
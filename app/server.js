const express = require('express');
const app = express();

const VERSION = process.env.APP_VERSION || 'v1';
const FAIL = process.env.FAIL_MODE === 'true';

// Health check stays healthy even in fail mode, so the deployment
// reaches the traffic-shifting stage and the 5xx alarm can trigger rollback.
app.get('/health', (req, res) => res.status(200).send('ok'));

app.get('/', (req, res) => {
  if (FAIL) {
    return res.status(500).json({ version: VERSION, error: 'simulated failure' });
  }
  res.json({ version: VERSION, message: 'hello from UC13' });
});

app.listen(3000, '0.0.0.0', () => console.log(`app ${VERSION} listening on 3000`));

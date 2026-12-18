import test from 'node:test';
import assert from 'node:assert/strict';
import { server } from '../src/app.js';

test('config exposes documented provisional configurable plans without wellness data endpoints', async () => {
  await new Promise(resolve => server.listen(0, resolve));
  try {
    const response = await fetch(`http://127.0.0.1:${server.address().port}/api/v1/config`);
    assert.equal(response.status, 200);
    const config = await response.json();
    assert.equal(config.pricingStatus, 'configurable-provisional');
    assert.equal(config.currency, 'INR');
    assert.equal(config.billingPeriod, 'month');
    assert.deepEqual(config.plans, [
      { id: 'basic', name: 'Basic', priceInr: 199 },
      { id: 'pro', name: 'Pro', priceInr: 399 },
    ]);
    assert.equal(config.minAge, 18);
  } finally {
    await new Promise(resolve => server.close(resolve));
  }
});

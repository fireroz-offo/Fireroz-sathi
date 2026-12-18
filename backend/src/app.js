import http from 'node:http';
import { config } from './config.js';

export function handler(req, res) {
  res.setHeader('Content-Type', 'application/json');
  res.setHeader('Access-Control-Allow-Origin', '*');
  if (req.url === '/health' || req.url === '/api/v1/health') {
    return res.end(JSON.stringify({ ok: true, app: 'Fireroz Saathi', phase: 1, time: new Date().toISOString() }));
  }
  if (req.url === '/api/v1/config') {
    return res.end(JSON.stringify({
      languages: ['hindi', 'english', 'hinglish'],
      minAge: 18,
      currency: 'INR',
      billingPeriod: 'month',
      pricingStatus: 'configurable-provisional',
      plans: config.plans,
    }));
  }
  res.statusCode = 404;
  res.end(JSON.stringify({ error: 'not_found' }));
}

export const server = http.createServer(handler);

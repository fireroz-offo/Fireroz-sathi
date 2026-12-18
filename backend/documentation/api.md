# Phase 1 API

- `GET /health` and `GET /api/v1/health`: process health.
- `GET /api/v1/config`: available languages, minimum age, and plan configuration.

Plan names are `Basic` and `Pro`; defaults are provisional examples of INR 199/month and INR 399/month. The API marks pricing as `configurable-provisional`; override `BASIC_PLAN_PRICE_INR` and `PRO_PLAN_PRICE_INR` at runtime. They are not finalized subscription offers. Phase 1 has no endpoint that accepts or uploads wellness data.

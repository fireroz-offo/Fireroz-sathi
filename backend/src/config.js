const positiveNumber = (value, fallback) => {
  const number = Number(value);
  return Number.isFinite(number) && number >= 0 ? number : fallback;
};

export const config = {
  port: process.env.PORT || 8080,
  env: process.env.NODE_ENV || 'development',
  plans: [
    { id: 'basic', name: 'Basic', priceInr: positiveNumber(process.env.BASIC_PLAN_PRICE_INR, 199) },
    { id: 'pro', name: 'Pro', priceInr: positiveNumber(process.env.PRO_PLAN_PRICE_INR, 399) },
  ],
};

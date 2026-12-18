import test from 'node:test';
import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';

test('admin setup is branded and does not claim a populated operational dashboard', async () => {
  const source = await readFile(new URL('../src/main.jsx', import.meta.url), 'utf8');
  assert.match(source, /Fireroz Saathi Admin/);
  assert.match(source, /No fake dashboard/);
});

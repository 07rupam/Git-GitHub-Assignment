const test = require('node:test');
const assert = require('node:assert');
const { clampToZero } = require('../../src/js/s184.js');

test('clampToZero works as expected', () => {
  assert.strictEqual(clampToZero(-5), 0);
  assert.strictEqual(clampToZero(7), 7);
});

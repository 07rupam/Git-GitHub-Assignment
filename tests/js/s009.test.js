const test = require('node:test');
const assert = require('node:assert');
const { multiply } = require('../../src/js/s009.js');

test('multiply works as expected', () => {
  assert.strictEqual(multiply(3, 4), 12);
  assert.strictEqual(multiply(6, 5), 30);
});

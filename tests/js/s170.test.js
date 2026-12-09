const test = require('node:test');
const assert = require('node:assert');
const { discountPrice } = require('../../src/js/s170.js');

test('discountPrice works as expected', () => {
  assert.strictEqual(discountPrice(100, 20), 80);
  assert.strictEqual(discountPrice(50, 10), 40);
});

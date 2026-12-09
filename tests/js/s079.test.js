const test = require('node:test');
const assert = require('node:assert');
const { isOdd } = require('../../src/js/s079.js');

test('isOdd works as expected', () => {
  assert.strictEqual(isOdd(5), true);
  assert.strictEqual(isOdd(8), false);
});

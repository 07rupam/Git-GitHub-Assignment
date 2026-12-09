const test = require('node:test');
const assert = require('node:assert');
const { decrement } = require('../../src/js/s105.js');

test('decrement works as expected', () => {
  assert.strictEqual(decrement(5), 4);
  assert.strictEqual(decrement(1), 0);
});

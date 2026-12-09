const test = require('node:test');
const assert = require('node:assert');
const { lastItem } = require('../../src/js/s133.js');

test('lastItem works as expected', () => {
  assert.strictEqual(lastItem([10, 20, 30]), 30);
  assert.strictEqual(lastItem([4, 8]), 8);
});

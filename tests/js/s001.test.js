const test = require('node:test');
const assert = require('node:assert');
const { sumTo } = require('../../src/js/s001.js');

test('sumTo adds every number from 1 to n', () => {
  assert.strictEqual(sumTo(1), 1);
  assert.strictEqual(sumTo(10), 55);
});

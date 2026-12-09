const test = require('node:test');
const assert = require('node:assert');
const { sumTo } = require('../../src/js/s141.js');

test('sumTo works as expected', () => {
  assert.strictEqual(sumTo(1), 1);
  assert.strictEqual(sumTo(5), 15);
});

const test = require('node:test');
const assert = require('node:assert');
const { sumTo } = require('../../src/js/xdarkphoneix.js');

test('sumTo adds every number from 1 to n', () => {
  assert.strictEqual(sumTo(1), 1);
  assert.strictEqual(sumTo(5), 15);
});

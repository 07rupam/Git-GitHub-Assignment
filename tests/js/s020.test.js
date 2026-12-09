const test = require('node:test');
const assert = require('node:assert');
const { doubleNumber } = require('../../src/js/s020.js');

test('doubleNumber works as expected', () => {
  assert.strictEqual(doubleNumber(5), 10);
  assert.strictEqual(doubleNumber(12), 24);
});

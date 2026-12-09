const test = require('node:test');
const assert = require('node:assert');
const { divide } = require('../../src/js/s011.js');

test('divide works as expected', () => {
  assert.strictEqual(divide(12, 3), 4);
  assert.strictEqual(divide(9, 2), 4.5);
});

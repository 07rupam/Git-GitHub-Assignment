const test = require('node:test');
const assert = require('node:assert');
const { isEven } = require('../../src/js/s075.js');

test('isEven works as expected', () => {
  assert.strictEqual(isEven(4), true);
  assert.strictEqual(isEven(7), false);
});

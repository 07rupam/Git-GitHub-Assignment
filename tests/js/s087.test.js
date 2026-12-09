const test = require('node:test');
const assert = require('node:assert');
const { isAdult } = require('../../src/js/s087.js');

test('isAdult works as expected', () => {
  assert.strictEqual(isAdult(20), true);
  assert.strictEqual(isAdult(15), false);
});

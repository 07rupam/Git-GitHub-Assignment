const test = require('node:test');
const assert = require('node:assert');
const { isFreezing } = require('../../src/js/s164.js');

test('isFreezing works as expected', () => {
  assert.strictEqual(isFreezing(-5), true);
  assert.strictEqual(isFreezing(20), false);
});

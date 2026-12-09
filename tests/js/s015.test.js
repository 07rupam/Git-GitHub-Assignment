const test = require('node:test');
const assert = require('node:assert');
const { square } = require('../../src/js/s015.js');

test('square works as expected', () => {
  assert.strictEqual(square(4), 16);
  assert.strictEqual(square(7), 49);
});

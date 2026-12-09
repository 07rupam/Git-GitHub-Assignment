const test = require('node:test');
const assert = require('node:assert');
const { isZero } = require('../../src/js/s085.js');

test('isZero works as expected', () => {
  assert.strictEqual(isZero(0), true);
  assert.strictEqual(isZero(1), false);
});

const test = require('node:test');
const assert = require('node:assert');
const { negate } = require('../../src/js/s101.js');

test('negate works as expected', () => {
  assert.strictEqual(negate(5), -5);
  assert.strictEqual(negate(-3), 3);
});

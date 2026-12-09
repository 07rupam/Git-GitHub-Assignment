const test = require('node:test');
const assert = require('node:assert');
const { hasElement } = require('../../src/js/s167.js');

test('hasElement works as expected', () => {
  assert.strictEqual(hasElement([1, 2, 3], 2), true);
  assert.strictEqual(hasElement([1, 2, 3], 9), false);
});

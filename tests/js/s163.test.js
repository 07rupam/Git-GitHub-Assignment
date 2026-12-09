const test = require('node:test');
const assert = require('node:assert');
const { isPassing } = require('../../src/js/s163.js');

test('isPassing works as expected', () => {
  assert.strictEqual(isPassing(65), true);
  assert.strictEqual(isPassing(25), false);
});

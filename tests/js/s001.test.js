const test = require('node:test');
const assert = require('node:assert');
const { add } = require('../../src/js/s001.js');

test('add works as expected', () => {
  assert.strictEqual(add(2, 3), 5);
  assert.strictEqual(add(10, 4), 14);
});

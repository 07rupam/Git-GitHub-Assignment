const test = require('node:test');
const assert = require('node:assert');
const { absoluteValue } = require('../../src/js/s100.js');

test('absoluteValue works as expected', () => {
  assert.strictEqual(absoluteValue(-7), 7);
  assert.strictEqual(absoluteValue(4), 4);
});

const test = require('node:test');
const assert = require('node:assert');
const { lastChar } = require('../../src/js/s117.js');

test('lastChar works as expected', () => {
  assert.strictEqual(lastChar("apple"), "e");
  assert.strictEqual(lastChar("dog"), "g");
});

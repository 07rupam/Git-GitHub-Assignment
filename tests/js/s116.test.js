const test = require('node:test');
const assert = require('node:assert');
const { firstChar } = require('../../src/js/s116.js');

test('firstChar works as expected', () => {
  assert.strictEqual(firstChar("apple"), "a");
  assert.strictEqual(firstChar("zebra"), "z");
});

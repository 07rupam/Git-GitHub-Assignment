const test = require('node:test');
const assert = require('node:assert');
const { containsWord } = require('../../src/js/s122.js');

test('containsWord works as expected', () => {
  assert.strictEqual(containsWord("hello world", "world"), true);
  assert.strictEqual(containsWord("hello world", "cat"), false);
});

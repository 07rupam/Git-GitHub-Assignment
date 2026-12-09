const test = require('node:test');
const assert = require('node:assert');
const { stringLength } = require('../../src/js/s114.js');

test('stringLength works as expected', () => {
  assert.strictEqual(stringLength("hello"), 5);
  assert.strictEqual(stringLength("cat"), 3);
});

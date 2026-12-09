const test = require('node:test');
const assert = require('node:assert');
const { countEvens } = require('../../src/js/s156.js');

test('countEvens works as expected', () => {
  assert.strictEqual(countEvens([1, 2, 3, 4, 6]), 3);
});

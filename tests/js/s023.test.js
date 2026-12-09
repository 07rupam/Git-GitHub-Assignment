const test = require('node:test');
const assert = require('node:assert');
const { tripleNumber } = require('../../src/js/s023.js');

test('tripleNumber works as expected', () => {
  assert.strictEqual(tripleNumber(4), 12);
  assert.strictEqual(tripleNumber(7), 21);
});

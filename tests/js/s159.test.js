const test = require('node:test');
const assert = require('node:assert');
const { averageOfThree } = require('../../src/js/s159.js');

test('averageOfThree works as expected', () => {
  assert.strictEqual(averageOfThree(3, 6, 9), 6);
  assert.strictEqual(averageOfThree(2, 4, 6), 4);
});

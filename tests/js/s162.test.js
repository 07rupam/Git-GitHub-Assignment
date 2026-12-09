const test = require('node:test');
const assert = require('node:assert');
const { powerOfTwo } = require('../../src/js/s162.js');

test('powerOfTwo works as expected', () => {
  assert.strictEqual(powerOfTwo(3), 8);
  assert.strictEqual(powerOfTwo(5), 32);
});

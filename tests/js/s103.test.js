const test = require('node:test');
const assert = require('node:assert');
const { increment } = require('../../src/js/s103.js');

test('increment works as expected', () => {
  assert.strictEqual(increment(5), 6);
  assert.strictEqual(increment(0), 1);
});

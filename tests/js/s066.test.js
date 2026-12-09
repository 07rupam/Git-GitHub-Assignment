const test = require('node:test');
const assert = require('node:assert');
const { metersToCm } = require('../../src/js/s066.js');

test('metersToCm works as expected', () => {
  assert.strictEqual(metersToCm(2), 200);
  assert.strictEqual(metersToCm(5), 500);
});

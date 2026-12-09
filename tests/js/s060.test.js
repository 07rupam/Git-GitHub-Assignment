const test = require('node:test');
const assert = require('node:assert');
const { daysToHours } = require('../../src/js/s060.js');

test('daysToHours works as expected', () => {
  assert.strictEqual(daysToHours(2), 48);
  assert.strictEqual(daysToHours(3), 72);
});

const test = require('node:test');
const assert = require('node:assert');
const { hoursToMinutes } = require('../../src/js/s050.js');

test('hoursToMinutes works as expected', () => {
  assert.strictEqual(hoursToMinutes(2), 120);
  assert.strictEqual(hoursToMinutes(5), 300);
});

const test = require('node:test');
const assert = require('node:assert');
const { minutesToSeconds } = require('../../src/js/s053.js');

test('minutesToSeconds works as expected', () => {
  assert.strictEqual(minutesToSeconds(2), 120);
  assert.strictEqual(minutesToSeconds(3), 180);
});

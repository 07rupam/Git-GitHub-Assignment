const test = require('node:test');
const assert = require('node:assert');
const { isWeekend } = require('../../src/js/s166.js');

test('isWeekend works as expected', () => {
  assert.strictEqual(isWeekend("Saturday"), true);
  assert.strictEqual(isWeekend("Tuesday"), false);
});

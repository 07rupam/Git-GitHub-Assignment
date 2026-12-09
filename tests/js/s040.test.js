const test = require('node:test');
const assert = require('node:assert');
const { triangleArea } = require('../../src/js/s040.js');

test('triangleArea works as expected', () => {
  assert.strictEqual(triangleArea(4, 6), 12);
  assert.strictEqual(triangleArea(5, 4), 10);
});

const test = require('node:test');
const assert = require('node:assert');
const { cube } = require('../../src/js/s018.js');

test('cube works as expected', () => {
  assert.strictEqual(cube(2), 8);
  assert.strictEqual(cube(3), 27);
});

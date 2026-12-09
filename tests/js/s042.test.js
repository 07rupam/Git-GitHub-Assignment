const test = require('node:test');
const assert = require('node:assert');
const { squarePerimeter } = require('../../src/js/s042.js');

test('squarePerimeter works as expected', () => {
  assert.strictEqual(squarePerimeter(5), 20);
  assert.strictEqual(squarePerimeter(9), 36);
});

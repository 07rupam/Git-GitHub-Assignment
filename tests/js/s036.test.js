const test = require('node:test');
const assert = require('node:assert');
const { rectanglePerimeter } = require('../../src/js/s036.js');

test('rectanglePerimeter works as expected', () => {
  assert.strictEqual(rectanglePerimeter(4, 5), 18);
  assert.strictEqual(rectanglePerimeter(3, 7), 20);
});

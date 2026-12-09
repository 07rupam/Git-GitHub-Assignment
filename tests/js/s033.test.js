const test = require('node:test');
const assert = require('node:assert');
const { rectangleArea } = require('../../src/js/s033.js');

test('rectangleArea works as expected', () => {
  assert.strictEqual(rectangleArea(4, 5), 20);
  assert.strictEqual(rectangleArea(3, 7), 21);
});

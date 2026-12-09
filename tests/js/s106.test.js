const test = require('node:test');
const assert = require('node:assert');
const { greet } = require('../../src/js/s106.js');

test('greet works as expected', () => {
  assert.strictEqual(greet("Asha"), "Hello, Asha");
  assert.strictEqual(greet("Sam"), "Hello, Sam");
});

const test = require('node:test');
const assert = require('node:assert');
const { shout } = require('../../src/js/s108.js');

test('shout works as expected', () => {
  assert.strictEqual(shout("hello"), "HELLO");
});

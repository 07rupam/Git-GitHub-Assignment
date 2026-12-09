const test = require('node:test');
const assert = require('node:assert');
const { whisper } = require('../../src/js/s109.js');

test('whisper works as expected', () => {
  assert.strictEqual(whisper("HELLO"), "hello");
});

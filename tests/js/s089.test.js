const test = require('node:test');
const assert = require('node:assert');
const { canVote } = require('../../src/js/s089.js');

test('canVote works as expected', () => {
  assert.strictEqual(canVote(18), true);
  assert.strictEqual(canVote(16), false);
});

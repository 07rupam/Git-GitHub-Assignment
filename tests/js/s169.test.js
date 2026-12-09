const test = require('node:test');
const assert = require('node:assert');
const { joinWithDash } = require('../../src/js/s169.js');

test('joinWithDash works as expected', () => {
  assert.strictEqual(joinWithDash("git", "hub"), "git-hub");
});

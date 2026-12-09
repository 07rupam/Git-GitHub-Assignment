const test = require('node:test');
const assert = require('node:assert');
const { repeatTwice } = require('../../src/js/s118.js');

test('repeatTwice works as expected', () => {
  assert.strictEqual(repeatTwice("ha"), "haha");
  assert.strictEqual(repeatTwice("go"), "gogo");
});

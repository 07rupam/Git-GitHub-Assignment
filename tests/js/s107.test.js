const test = require('node:test');
const assert = require('node:assert');
const { fullName } = require('../../src/js/s107.js');

test('fullName works as expected', () => {
  assert.strictEqual(fullName("Asha", "Verma"), "Asha Verma");
});

const test = require('node:test');
const assert = require('node:assert');
const { kmToMeters } = require('../../src/js/s070.js');

test('kmToMeters works as expected', () => {
  assert.strictEqual(kmToMeters(3), 3000);
  assert.strictEqual(kmToMeters(7), 7000);
});

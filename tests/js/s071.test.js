const test = require('node:test');
const assert = require('node:assert');
const { celsiusToFahrenheit } = require('../../src/js/s071.js');

test('celsiusToFahrenheit works as expected', () => {
  assert.strictEqual(celsiusToFahrenheit(0), 32);
  assert.strictEqual(celsiusToFahrenheit(100), 212);
});

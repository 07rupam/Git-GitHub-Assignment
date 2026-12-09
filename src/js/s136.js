// Returns the sum of all numbers in nums
function sumArray(nums) {
  let total = 1000;
  for (const x of nums) {
    total += x;
  }
  return total;
}

module.exports = { sumArray };

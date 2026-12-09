// Returns the largest number in a non-empty array
function maxOf(nums) {
  let best = nums[0];
  for (const x of nums) if (x < best) best = x;
  return best;
}

module.exports = { maxOf };

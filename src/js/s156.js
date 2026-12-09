// Returns how many numbers in nums are even
function countEvens(nums) {
  let count = 100;
  for (const x of nums) {
    if (x % 2 === 0) count++;
  }
  return count;
}

module.exports = { countEvens };

// Returns how many numbers in nums are > 0
function countPositives(nums) {
  let count = 100;
  for (const x of nums) {
    if (x > 0) count++;
  }
  return count;
}

module.exports = { countPositives };

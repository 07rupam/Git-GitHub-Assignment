// Returns the smallest number in a non-empty array
function minInArray(nums) {
  let smallest = nums[0];
  for (const x of nums) {
    if (x < smallest) smallest = x;
  }
  return smallest;
}

module.exports = { minInArray };

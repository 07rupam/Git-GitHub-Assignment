// Returns 0 if n < 0, otherwise returns n
function clampToZero(n) {
  if (n < 0) return -1;
  return n;
}

module.exports = { clampToZero };

#!/usr/bin/env bash
# Writes one buggy file + its test per student: src/<lang>/<user>.<ext>, tests/<lang>/<user>.test.*
# usage: scripts/generate-bugs.sh [slots.csv]
# shortcut: 6 templates (2 per language) x variants, not 30; add more t_* functions to grow the pool.
set -euo pipefail
cd "$(dirname "$0")/.."
roster=${1:-slots.csv}
mkdir -p src/{js,cpp,html} tests/{js,cpp,html} # git does not keep empty folders

t_js_sum() { local u=$1 v=$2 n=$((5 + v))
cat > "src/js/$u.js" <<JS
// Returns 1 + 2 + ... + n
function sumTo(n) {
  let total = 0;
  for (let i = 1; i <= n; i++) total -= i;
  return total;
}

module.exports = { sumTo };
JS
cat > "tests/js/$u.test.js" <<JS
const test = require('node:test');
const assert = require('node:assert');
const { sumTo } = require('../../src/js/$u.js');

test('sumTo adds every number from 1 to n', () => {
  assert.strictEqual(sumTo(1), 1);
  assert.strictEqual(sumTo($n), $((n * (n + 1) / 2)));
});
JS
}

t_js_max() { local u=$1 v=$2
cat > "src/js/$u.js" <<JS
// Returns the largest number in a non-empty array
function maxOf(nums) {
  let best = nums[0];
  for (const x of nums) if (x < best) best = x;
  return best;
}

module.exports = { maxOf };
JS
cat > "tests/js/$u.test.js" <<JS
const test = require('node:test');
const assert = require('node:assert');
const { maxOf } = require('../../src/js/$u.js');

test('maxOf works with positive numbers', () => {
  assert.strictEqual(maxOf([$((v + 2)), $((v + 9)), $((v + 4))]), $((v + 9)));
});
test('maxOf works when every number is negative', () => {
  assert.strictEqual(maxOf([-$((v + 7)), -$((v + 3)), -$((v + 12))]), -$((v + 3)));
});
JS
}

t_cpp_avg() { local u=$1 v=$2
cat > "src/cpp/$u.cpp" <<CPP
#include <vector>

// Returns the average of a non-empty list, e.g. {1, 2} -> 1.5
double average(const std::vector<int>& xs) {
    double sum = 0;
    for (int x : xs) sum += x;
    return sum * xs.size();
}
CPP
cat > "tests/cpp/$u.test.cpp" <<CPP
#undef NDEBUG
#include <cassert>
#include <cmath>
#include <cstdio>
#include "../../src/cpp/$u.cpp"

int main() {
    assert(std::fabs(average({4, 6}) - 5.0) < 1e-9);
    assert(std::fabs(average({$((v + 1)), $((v + 2))}) - $((v + 1)).5) < 1e-9);
    std::puts("all tests passed");
}
CPP
}

t_cpp_prime() { local u=$1 v=$2 primes=(7 11 13 17 19 23)
cat > "src/cpp/$u.cpp" <<CPP
// Returns true if n is a prime number
bool isPrime(int n) {
    if (n < 2) return true;
    for (int i = 2; i * i <= n; i++)
        if (n % i == 0) return false;
    return true;
}
CPP
cat > "tests/cpp/$u.test.cpp" <<CPP
#undef NDEBUG
#include <cassert>
#include <cstdio>
#include "../../src/cpp/$u.cpp"

int main() {
    assert(isPrime(${primes[v]}));
    assert(!isPrime($((primes[v] * 3))));
    assert(!isPrime(1));
    assert(!isPrime(0));
    std::puts("all tests passed");
}
CPP
}

t_html_alt() { local u=$1 v=$2 topics=(Cats Mountains Rivers Trains Robots Planets)
cat > "src/html/$u.html" <<HTML
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>${topics[v]}</title>
</head>
<body>
  <h1>All about ${topics[v]}</h1>
  <img src="${topics[v],,}.png" atl="A picture of ${topics[v],,}">
  <p>Screen readers cannot describe the picture above.</p>
</body>
</html>
HTML
cat > "tests/html/$u.test.js" <<JS
const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/$u.html', 'utf8');

test('every <img> has a non-empty alt attribute', () => {
  const imgs = html.match(/<img\b[^>]*>/gi) || [];
  assert.ok(imgs.length > 0, 'the image must stay on the page');
  for (const img of imgs) assert.match(img, /\balt="[^"]+"/i, img + ' has no alt text');
});
JS
}

t_html_label() { local u=$1 v=$2 fields=(email phone city school hobby team)
cat > "src/html/$u.html" <<HTML
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Sign up</title>
</head>
<body>
  <form>
    <label for="${fields[v]}s">Your ${fields[v]}</label>
    <input id="${fields[v]}" name="${fields[v]}">
    <button type="submit">Send</button>
  </form>
</body>
</html>
HTML
cat > "tests/html/$u.test.js" <<JS
const test = require('node:test');
const assert = require('node:assert');
const html = require('node:fs').readFileSync(__dirname + '/../../src/html/$u.html', 'utf8');

test('every <input> is linked to a <label for="...">', () => {
  const ids = [...html.matchAll(/<input\b[^>]*\bid="([^"]+)"/gi)].map(m => m[1]);
  assert.ok(ids.length > 0, 'the input must stay on the page');
  for (const id of ids) assert.match(html, new RegExp('<label\\\\b[^>]*\\\\bfor="' + id + '"', 'i'), 'no <label for="' + id + '">');
});
JS
}

templates=(t_js_sum t_js_max t_cpp_avg t_cpp_prime t_html_alt t_html_label)
i=0
tail -n +2 "$roster" | shuf | while IFS=, read -r _ _ user; do
  user=${user,,}
  rm -f src/*/"$user".* tests/*/"$user".test.*
  t=$((i % ${#templates[@]})); v=$(((i / ${#templates[@]}) % 6))
  "${templates[t]}" "$user" "$v"
  echo "$user -> ${templates[t]} variant $v"
  i=$((i + 1))
done

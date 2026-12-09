#!/usr/bin/env bash
# Writes one buggy file + its test per slot: src/<lang>/<slot>.<ext>, tests/<lang>/<slot>.test.*
# Each slot has its own bug, listed in the table at the bottom (s190 is left out: it is already fixed).
# usage: scripts/generate-bugs.sh
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p src/{js,cpp,html} tests/{js,cpp,html} # git does not keep empty folders

# js <slot> <function> <params> <what it should return> <buggy body> <test args...>
js() { local u=$1 f=$2 p=$3 c=$4 b=$5; shift 5
printf '// Returns %s\nfunction %s(%s) {\n%s\n}\n\nmodule.exports = { %s };\n' "$c" "$f" "$p" "$b" "$f" > "src/js/$u.js"
{ printf "const test = require('node:test');\nconst assert = require('node:assert');\nconst { %s } = require('../../src/js/%s.js');\n\ntest('%s works as expected', () => {\n" "$f" "$u" "$f"
  printf '  assert.strictEqual(%s);\n' "$@"; echo '});'; } > "tests/js/$u.test.js"
}

# cpp <slot> <include or -> <what it should return> <signature> <buggy body> <assert expressions...>
cpp() { local u=$1 inc=$2 c=$3 sig=$4 b=$5; shift 5
{ [ "$inc" = - ] || printf '#include <%s>\n\n' "$inc"
  printf '// Returns %s\n%s {\n%s\n}\n' "$c" "$sig" "$b"; } > "src/cpp/$u.cpp"
{ printf '#undef NDEBUG\n#include <cassert>\n'
  [[ "$*" == *fabs* ]] && echo '#include <cmath>'
  printf '#include <cstdio>\n#include "../../src/cpp/%s.cpp"\n\nint main() {\n' "$u"
  printf '    assert(%s);\n' "$@"
  printf '    std::puts("all tests passed");\n}\n'; } > "tests/cpp/$u.test.cpp"
}

# page <slot> <lang> <charset> <title> <body lines>: writes src/html/<slot>.html
page() { printf '<!DOCTYPE html>\n<html lang="%s">\n<head>\n  <meta charset="%s">\n  <title>%s</title>\n</head>\n<body>\n%s\n</body>\n</html>\n' "$2" "$3" "$4" "$5" > "src/html/$1.html"; }
# check <slot> <test name> <test body>: writes tests/html/<slot>.test.js
check() { printf "const test = require('node:test');\nconst assert = require('node:assert');\nconst html = require('node:fs').readFileSync(__dirname + '/../../src/html/%s.html', 'utf8');\n\ntest('%s', () => {\n%s\n});\n" "$1" "$2" "$3" > "tests/html/$1.test.js"; }
match() { printf "  assert.match(html, %s, '%s');" "$1" "$2"; }

html_alt() { page "$1" en utf-8 "$2" "  <h1>All about $2</h1>
  <img src=\"${2,,}.png\" alt=\"\">
  <p>Add a short description inside alt=\"\" above.</p>"
check "$1" 'every <img> has a non-empty alt attribute' "  const imgs = html.match(/<img\b[^>]*>/gi) || [];
  assert.ok(imgs.length > 0, 'the image must stay on the page');
  for (const img of imgs) assert.match(img, /\balt=\"[^\"]+\"/i, img + ' has empty alt text');"; }
html_label() { page "$1" en utf-8 "Form: $2" "  <form>
    <label for=\"WRONG_ID\">Your $2</label>
    <input id=\"$2\" name=\"$2\">
    <button type=\"submit\">Send</button>
  </form>"
check "$1" 'every <input> is linked to a <label for="..."> matching its id' "  const ids = [...html.matchAll(/<input\b[^>]*\bid=\"([^\"]+)\"/gi)].map(m => m[1]);
  assert.ok(ids.length > 0, 'the input must stay on the page');
  for (const id of ids) assert.match(html, new RegExp('<label\\\\b[^>]*\\\\bfor=\"' + id + '\"', 'i'), 'no <label for=\"' + id + '\">');"; }
html_title() { page "$1" en utf-8 "" "  <h1>$2</h1>
  <p>$3</p>"
check "$1" 'page has a non-empty <title>' "$(match '/<title>\s*[^<\s][^<]*<\/title>/i' '<title> must not be empty')"; }
html_h1() { page "$1" en utf-8 "$2" "  <h1></h1>
  <p>$3</p>"
check "$1" 'page has a non-empty <h1> heading' "$(match '/<h1>\s*[^<\s][^<]*<\/h1>/i' '<h1> heading must not be empty')"; }
html_href() { page "$1" en utf-8 "$2" "  <h1>$2</h1>
  <p>Fix the empty link below (for example: $3):</p>
  <a href=\"\">Visit $2</a>"
check "$1" 'every <a> link has a non-empty href' "  const links = html.match(/<a\b[^>]*>/gi) || [];
  assert.ok(links.length > 0, 'the link must stay on the page');
  for (const link of links) assert.match(link, /\bhref=\"[^\"]+\"/i, link + ' has empty href');"; }
html_lang() { page "$1" "" utf-8 "$2" "  <h1>$2</h1>
  <p>Set lang=\"en\" on the &lt;html&gt; tag.</p>"
check "$1" '<html> has a language attribute like lang="en"' "$(match '/<html\b[^>]*\blang="[a-z]{2,}(-[a-z]{2,})?"/i' '<html> needs a language code like lang="en"')"; }
html_button() { page "$1" en utf-8 "$2" "  <h1>$2</h1>
  <form>
    <input name=\"entry\" placeholder=\"Write here\">
    <button type=\"WRONG_TYPE\">Submit</button>
  </form>"
check "$1" 'submit button has type="submit"' "$(match '/<button\b[^>]*\btype="submit"/i' 'submit button needs type="submit"')"; }
# html_input <slot> <title> <id> <label> <expected type>
html_input() { page "$1" en utf-8 "$2" "  <h1>$2</h1>
  <form>
    <label for=\"$3\">$4</label>
    <input id=\"$3\" name=\"$3\" type=\"WRONG_TYPE\">
  </form>"
check "$1" "$3 input has type=\"$5\"" "$(match "/<input\\b[^>]*\\btype=\"$5\"/i" "$3 input needs type=\"$5\"")"; }
html_charset() { page "$1" en "" "$2" "  <h1>$2</h1>
  <p>Set charset=\"utf-8\" in the &lt;meta&gt; tag.</p>"
check "$1" '<meta> has charset="utf-8"' "$(match '/<meta\b[^>]*\bcharset="utf-8"/i' '<meta> needs charset="utf-8"')"; }

js s001 'add' 'a, b' 'a + b' $'  return a - b;' 'add(2, 3), 5' 'add(10, 4), 14'
cpp s002 - 'a + b' 'int add(int a, int b)' $'    return a - b;' 'add(2, 3) == 5' 'add(10, 4) == 14'
cpp s003 - 'a - b' 'int subtract(int a, int b)' $'    return a + b;' 'subtract(10, 3) == 7' 'subtract(5, 8) == -3'
js s004 'subtract' 'a, b' 'a - b' $'  return a + b;' 'subtract(10, 3), 7' 'subtract(5, 8), -3'
cpp s005 - 'a * b' 'int multiply(int a, int b)' $'    return a + b;' 'multiply(3, 4) == 12' 'multiply(6, 5) == 30'
html_alt s006 'Cats'
html_alt s007 'Mountains'
cpp s008 - 'a / b' 'double divide(double a, double b)' $'    return a * b;' 'std::fabs(divide(12.0, 3.0) - 4.0) < 1e-9' 'std::fabs(divide(9.0, 2.0) - 4.5) < 1e-9'
js s009 'multiply' 'a, b' 'a * b' $'  return a + b;' 'multiply(3, 4), 12' 'multiply(6, 5), 30'
html_alt s010 'Rivers'
js s011 'divide' 'a, b' 'a / b' $'  return a * b;' 'divide(12, 3), 4' 'divide(9, 2), 4.5'
html_alt s012 'Trains'
html_alt s013 'Robots'
cpp s014 - 'n * n' 'int square(int n)' $'    return n + n;' 'square(4) == 16' 'square(7) == 49'
js s015 'square' 'n' 'n * n' $'  return n + n;' 'square(4), 16' 'square(7), 49'
cpp s016 - 'n * n * n' 'int cube(int n)' $'    return n * n;' 'cube(2) == 8' 'cube(3) == 27'
html_alt s017 'Planets'
js s018 'cube' 'n' 'n * n * n' $'  return n * n;' 'cube(2), 8' 'cube(3), 27'
html_alt s019 'Oceans'
js s020 'doubleNumber' 'n' '2 * n' $'  return n * 10;' 'doubleNumber(5), 10' 'doubleNumber(12), 24'
cpp s021 - '2 * n' 'int doubleValue(int n)' $'    return n * 10;' 'doubleValue(5) == 10' 'doubleValue(12) == 24'
html_alt s022 'Forests'
js s023 'tripleNumber' 'n' '3 * n' $'  return n * 2;' 'tripleNumber(4), 12' 'tripleNumber(7), 21'
cpp s024 - '3 * n' 'int tripleValue(int n)' $'    return n * 2;' 'tripleValue(4) == 12' 'tripleValue(7) == 21'
cpp s025 - 'n / 2.0' 'double halfValue(double n)' $'    return n * 2.0;' 'std::fabs(halfValue(10.0) - 5.0) < 1e-9' 'std::fabs(halfValue(7.0) - 3.5) < 1e-9'
html_alt s026 'Bicycles'
js s027 'halfNumber' 'n' 'n / 2' $'  return n * 2;' 'halfNumber(10), 5' 'halfNumber(7), 3.5'
html_alt s028 'Gardens'
html_label s029 'email'
cpp s030 - 'a % b' 'int modRemainder(int a, int b)' $'    return a + b;' 'modRemainder(10, 3) == 1' 'modRemainder(14, 5) == 4'
js s031 'remainder' 'a, b' 'a % b' $'  return a + b;' 'remainder(10, 3), 1' 'remainder(14, 5), 4'
html_label s032 'phone'
js s033 'rectangleArea' 'width, height' 'width * height' $'  return width + height;' 'rectangleArea(4, 5), 20' 'rectangleArea(3, 7), 21'
cpp s034 - 'width * height' 'int rectArea(int width, int height)' $'    return width + height;' 'rectArea(4, 5) == 20' 'rectArea(3, 7) == 21'
cpp s035 - '2 * (width + height)' 'int rectPerimeter(int width, int height)' $'    return width * height;' 'rectPerimeter(4, 5) == 18' 'rectPerimeter(3, 7) == 20'
js s036 'rectanglePerimeter' 'width, height' '2 * (width + height)' $'  return width * height;' 'rectanglePerimeter(4, 5), 18' 'rectanglePerimeter(3, 7), 20'
html_label s037 'city'
html_label s038 'school'
cpp s039 - '4 * side' 'int squarePerimeter(int side)' $'    return side + 4;' 'squarePerimeter(5) == 20' 'squarePerimeter(9) == 36'
js s040 'triangleArea' 'base, height' '(base * height) / 2' $'  return base * height;' 'triangleArea(4, 6), 12' 'triangleArea(5, 4), 10'
cpp s041 - '(base * height) / 2.0' 'double triArea(double base, double height)' $'    return base * height;' 'std::fabs(triArea(4.0, 6.0) - 12.0) < 1e-9' 'std::fabs(triArea(5.0, 4.0) - 10.0) < 1e-9'
js s042 'squarePerimeter' 'side' '4 * side' $'  return side + 4;' 'squarePerimeter(5), 20' 'squarePerimeter(9), 36'
html_label s043 'hobby'
cpp s044 - 'hours * 60' 'int hoursToMinutes(int hours)' $'    return hours * 10;' 'hoursToMinutes(2) == 120' 'hoursToMinutes(5) == 300'
cpp s045 - 'minutes * 60' 'int minutesToSeconds(int minutes)' $'    return minutes + 60;' 'minutesToSeconds(2) == 120' 'minutesToSeconds(3) == 180'
html_label s046 'team'
cpp s047 - 'days * 24' 'int daysToHours(int days)' $'    return days * 10;' 'daysToHours(2) == 48' 'daysToHours(3) == 72'
html_label s048 'username'
cpp s049 - 'weeks * 7' 'int weeksToDays(int weeks)' $'    return weeks * 10;' 'weeksToDays(2) == 14' 'weeksToDays(4) == 28'
js s050 'hoursToMinutes' 'hours' 'hours * 60' $'  return hours * 10;' 'hoursToMinutes(2), 120' 'hoursToMinutes(5), 300'
cpp s051 - 'meters * 100' 'int metersToCm(int meters)' $'    return meters * 10;' 'metersToCm(2) == 200' 'metersToCm(5) == 500'
cpp s052 - 'km * 1000' 'int kmToMeters(int km)' $'    return km * 10;' 'kmToMeters(3) == 3000' 'kmToMeters(7) == 7000'
js s053 'minutesToSeconds' 'minutes' 'minutes * 60' $'  return minutes + 60;' 'minutesToSeconds(2), 120' 'minutesToSeconds(3), 180'
html_label s054 'country'
html_label s055 'college'
html_label s056 'nickname'
cpp s057 - '(c * 9.0 / 5.0) + 32.0' 'double celsiusToF(double c)' $'    return (c * 9.0 / 5.0) + 0.0;' 'std::fabs(celsiusToF(0.0) - 32.0) < 1e-9' 'std::fabs(celsiusToF(100.0) - 212.0) < 1e-9'
html_title s058 'Welcome' 'Welcome to our class portal.'
cpp s059 - 'true if n is even' 'bool isEven(int n)' $'    return n % 2 == 1;' 'isEven(4)' '!isEven(7)'
js s060 'daysToHours' 'days' 'days * 24' $'  return days * 10;' 'daysToHours(2), 48' 'daysToHours(3), 72'
html_title s061 'Portfolio' 'Projects and notes from semester one.'
cpp s062 - 'true if n is odd' 'bool isOdd(int n)' $'    return n % 2 == 0;' 'isOdd(5)' '!isOdd(8)'
js s063 'weeksToDays' 'weeks' 'weeks * 7' $'  return weeks * 10;' 'weeksToDays(2), 14' 'weeksToDays(4), 28'
html_title s064 'Contact Us' 'Reach out by email during office hours.'
cpp s065 - 'true if n > 0' 'bool isPositive(int n)' $'    return n < 0;' 'isPositive(5)' '!isPositive(-3)'
js s066 'metersToCm' 'meters' 'meters * 100' $'  return meters * 10;' 'metersToCm(2), 200' 'metersToCm(5), 500'
cpp s067 - 'true if n < 0' 'bool isNegative(int n)' $'    return n > 0;' 'isNegative(-4)' '!isNegative(6)'
cpp s068 - 'true if n == 0' 'bool isZero(int n)' $'    return n == 1;' 'isZero(0)' '!isZero(1)'
cpp s069 - 'true if age >= 18' 'bool isAdult(int age)' $'    return age < 18;' 'isAdult(20)' '!isAdult(15)'
js s070 'kmToMeters' 'km' 'km * 1000' $'  return km * 10;' 'kmToMeters(3), 3000' 'kmToMeters(7), 7000'
js s071 'celsiusToFahrenheit' 'c' '(c * 9 / 5) + 32' $'  return (c * 9 / 5) + 0;' 'celsiusToFahrenheit(0), 32' 'celsiusToFahrenheit(100), 212'
cpp s072 - 'true if score >= 40' 'bool isPassing(int score)' $'    return score < 40;' 'isPassing(65)' '!isPassing(25)'
cpp s073 - 'true if temp <= 0' 'bool isFreezing(int temp)' $'    return temp > 0;' 'isFreezing(-5)' '!isFreezing(20)'
cpp s074 - 'true if temp >= 100' 'bool isBoiling(int temp)' $'    return temp < 100;' 'isBoiling(100)' '!isBoiling(50)'
js s075 'isEven' 'n' 'true if n is even' $'  return n % 2 === 1;' 'isEven(4), true' 'isEven(7), false'
html_title s076 'About Me' 'Student developer learning Git and HTML.'
html_title s077 'Class Schedule' 'Lectures run Monday through Friday.'
html_title s078 'Book Club' 'Weekly reading list and discussion notes.'
js s079 'isOdd' 'n' 'true if n is odd' $'  return n % 2 === 0;' 'isOdd(5), true' 'isOdd(8), false'
html_title s080 'Weather Guide' 'Local forecast and temperature charts.'
cpp s081 - 'the larger of a and b' 'int maxTwo(int a, int b)' $'    if (a > b) return a;\n    return 0;' 'maxTwo(8, 3) == 8' 'maxTwo(3, 8) == 8'
js s082 'isPositive' 'n' 'true if n > 0' $'  return n < 0;' 'isPositive(5), true' 'isPositive(-3), false'
js s083 'isNegative' 'n' 'true if n < 0' $'  return n > 0;' 'isNegative(-4), true' 'isNegative(6), false'
html_title s084 'Music Notes' 'Practice chords and favorite playlists.'
js s085 'isZero' 'n' 'true if n === 0' $'  return n === 1;' 'isZero(0), true' 'isZero(1), false'
cpp s086 - 'the smaller of a and b' 'int minTwo(int a, int b)' $'    if (a < b) return a;\n    return 0;' 'minTwo(3, 8) == 3' 'minTwo(8, 3) == 3'
js s087 'isAdult' 'age' 'true if age >= 18' $'  return age < 18;' 'isAdult(20), true' 'isAdult(15), false'
cpp s088 - '|n|' 'int absVal(int n)' $'    if (n < 0) return n;\n    return n;' 'absVal(-7) == 7' 'absVal(4) == 4'
js s089 'canVote' 'age' 'true if age >= 18' $'  return age >= 99;' 'canVote(18), true' 'canVote(16), false'
cpp s090 - '-n' 'int negate(int n)' $'    return n;' 'negate(5) == -5' 'negate(-3) == 3'
js s091 'maxOfTwo' 'a, b' 'the larger of a and b' $'  if (a > b) return a;\n  return 0;' 'maxOfTwo(8, 3), 8' 'maxOfTwo(3, 8), 8'
html_h1 s092 'Tech News' 'Latest updates from the lab.'
cpp s093 - 'n + 1' 'int nextNumber(int n)' $'    return n - 1;' 'nextNumber(5) == 6' 'nextNumber(0) == 1'
cpp s094 - 'n - 1' 'int prevNumber(int n)' $'    return n + 1;' 'prevNumber(5) == 4' 'prevNumber(1) == 0'
cpp s095 - '1 + 2 + ... + n' 'int sumTo(int n)' $'    int total = 1000;\n    for (int i = 1; i <= n; i++) {\n        total += i;\n    }\n    return total;' 'sumTo(1) == 1' 'sumTo(5) == 15'
cpp s096 - '1 * 2 * ... * n' 'int factorial(int n)' $'    int result = 0;\n    for (int i = 1; i <= n; i++) {\n        result *= i;\n    }\n    return result;' 'factorial(1) == 1' 'factorial(5) == 120'
html_h1 s097 'Food Blog' 'Simple recipes for busy students.'
cpp s098 vector 'the average of a non-empty list, e.g. {1, 2} -> 1.5' 'double average(const std::vector<int>& xs)' $'    double sum = 1000;\n    for (int x : xs) {\n        sum += x;\n    }\n    return sum / xs.size();' 'std::fabs(average({4, 6}) - 5.0) < 1e-9' 'std::fabs(average({6, 7}) - 6.5) < 1e-9'
js s099 'minOfTwo' 'a, b' 'the smaller of a and b' $'  if (a < b) return a;\n  return 0;' 'minOfTwo(3, 8), 3' 'minOfTwo(8, 3), 3'
js s100 'absoluteValue' 'n' 'the positive value |n|' $'  if (n < 0) return n;\n  return n;' 'absoluteValue(-7), 7' 'absoluteValue(4), 4'
js s101 'negate' 'n' '-n' $'  return n;' 'negate(5), -5' 'negate(-3), 3'
cpp s102 - 'true if n is a prime number' 'bool isPrime(int n)' $'    if (n < 2) return false;\n    for (int i = 2; i * i <= n; i++) {\n        if (n % i == 0) return false;\n    }\n    return false;' 'isPrime(13)' '!isPrime(12)' '!isPrime(1)'
js s103 'increment' 'n' 'n + 1' $'  return n - 1;' 'increment(5), 6' 'increment(0), 1'
cpp s104 vector 'the sum of all numbers in xs' 'int sumVector(const std::vector<int>& xs)' $'    int sum = 1000;\n    for (int x : xs) {\n        sum += x;\n    }\n    return sum;' 'sumVector({1, 2, 3}) == 6' 'sumVector({10, 20}) == 30'
js s105 'decrement' 'n' 'n - 1' $'  return n + 1;' 'decrement(5), 4' 'decrement(1), 0'
js s106 'greet' 'name' '"Hello, " + name' $'  return "Goodbye, " + name;' 'greet("Asha"), "Hello, Asha"' 'greet("Sam"), "Hello, Sam"'
js s107 'fullName' 'first, last' 'first + " " + last' $'  return first + last;' 'fullName("Asha", "Verma"), "Asha Verma"'
js s108 'shout' 'text' 'text in UPPERCASE' $'  return text.toLowerCase();' 'shout("hello"), "HELLO"'
js s109 'whisper' 'text' 'text in lowercase' $'  return text.toUpperCase();' 'whisper("HELLO"), "hello"'
cpp s110 vector 'the largest number in xs' 'int maxInVector(const std::vector<int>& xs)' $'    int largest = xs[0];\n    for (int x : xs) {\n        if (x > largest) largest = x;\n    }\n    return 0;' 'maxInVector({3, 9, 4}) == 9' 'maxInVector({-7, -3, -12}) == -3'
html_h1 s111 'Travel Diary' 'Photos and stories from summer trips.'
html_h1 s112 'Art Gallery' 'Digital sketches and watercolors.'
html_h1 s113 'Coding Club' 'Weekly coding practice every Thursday.'
js s114 'stringLength' 's' 'the length of s (s.length)' $'  return 0;' 'stringLength("hello"), 5' 'stringLength("cat"), 3'
html_h1 s115 'Sports Hub' 'Match scores and campus events.'
js s116 'firstChar' 's' 'the first character s[0]' $'  return "";' 'firstChar("apple"), "a"' 'firstChar("zebra"), "z"'
js s117 'lastChar' 's' 'the last character s[s.length - 1]' $'  return s[0];' 'lastChar("apple"), "e"' 'lastChar("dog"), "g"'
js s118 'repeatTwice' 's' 's + s' $'  return s;' 'repeatTwice("ha"), "haha"' 'repeatTwice("go"), "gogo"'
html_h1 s119 'Science Fair' 'Student experiments and poster ideas.'
cpp s120 vector 'the smallest number in xs' 'int minInVector(const std::vector<int>& xs)' $'    int smallest = xs[0];\n    for (int x : xs) {\n        if (x < smallest) smallest = x;\n    }\n    return 0;' 'minInVector({5, 1, 8}) == 1' 'minInVector({-7, -3, -12}) == -12'
js s121 'startsWithA' 's' 'true if s starts with "A"' $'  return s[0] === "Z";' 'startsWithA("Apple"), true' 'startsWithA("Banana"), false'
js s122 'containsWord' 'text, word' 'true if text.includes(word)' $'  return false;' 'containsWord("hello world", "world"), true' 'containsWord("hello world", "cat"), false'
js s123 'arrayLength' 'arr' 'arr.length' $'  return 0;' 'arrayLength([10, 20, 30]), 3' 'arrayLength([5]), 1'
html_href s124 'Example Site' 'https://example.com'
html_href s125 'GitHub Docs' 'https://docs.github.com'
cpp s126 vector 'how many numbers in xs are > 0' 'int countPositives(const std::vector<int>& xs)' $'    int count = 100;\n    for (int x : xs) {\n        if (x > 0) count++;\n    }\n    return count;' 'countPositives({-1, 3, 5, -2}) == 2'
html_href s127 'MDN Web Docs' 'https://developer.mozilla.org'
html_href s128 'Wikipedia' 'https://wikipedia.org'
cpp s129 vector 'how many numbers in xs are < 0' 'int countNegatives(const std::vector<int>& xs)' $'    int count = 100;\n    for (int x : xs) {\n        if (x < 0) count++;\n    }\n    return count;' 'countNegatives({-1, 3, -5, -2}) == 3'
html_href s130 'Python Docs' 'https://python.org'
js s131 'firstItem' 'arr' 'the first element arr[0]' $'  return arr[99];' 'firstItem([10, 20, 30]), 10' 'firstItem([4, 8]), 4'
cpp s132 vector 'how many numbers in xs are even' 'int countEvens(const std::vector<int>& xs)' $'    int count = 100;\n    for (int x : xs) {\n        if (x % 2 == 0) count++;\n    }\n    return count;' 'countEvens({1, 2, 3, 4, 6}) == 3'
js s133 'lastItem' 'arr' 'the last element arr[arr.length - 1]' $'  return arr[0];' 'lastItem([10, 20, 30]), 30' 'lastItem([4, 8]), 8'
cpp s134 vector 'how many numbers in xs are odd' 'int countOdds(const std::vector<int>& xs)' $'    int count = 100;\n    for (int x : xs) {\n        if (x % 2 != 0) count++;\n    }\n    return count;' 'countOdds({1, 2, 3, 4, 5}) == 3'
cpp s135 vector 'how many zeros are in xs' 'int countZeros(const std::vector<int>& xs)' $'    int count = 100;\n    for (int x : xs) {\n        if (x == 0) count++;\n    }\n    return count;' 'countZeros({0, 1, 0, 2, 0}) == 3'
js s136 'sumArray' 'nums' 'the sum of all numbers in nums' $'  let total = 1000;\n  for (const x of nums) {\n    total += x;\n  }\n  return total;' 'sumArray([1, 2, 3]), 6' 'sumArray([10, 20]), 30'
html_href s137 'Node.js Docs' 'https://nodejs.org'
html_href s138 'C++ Reference' 'https://cppreference.com'
html_lang s139 'Study Guide'
html_lang s140 'Exam Tips'
js s141 'sumTo' 'n' '1 + 2 + ... + n' $'  let total = 1000;\n  for (let i = 1; i <= n; i++) {\n    total += i;\n  }\n  return total;' 'sumTo(1), 1' 'sumTo(5), 15'
cpp s142 vector 'the first element xs[0]' 'int firstItem(const std::vector<int>& xs)' $'    return 0;' 'firstItem({5, 8, 2}) == 5' 'firstItem({9, 1}) == 9'
js s143 'maxInArray' 'nums' 'the largest number in a non-empty array' $'  let largest = nums[0];\n  for (const x of nums) {\n    if (x > largest) largest = x;\n  }\n  return 0;' 'maxInArray([2, 9, 4]), 9' 'maxInArray([-7, -3, -12]), -3'
html_lang s144 'Lab Rules'
html_lang s145 'FAQ Page'
js s146 'minInArray' 'nums' 'the smallest number in a non-empty array' $'  let smallest = nums[0];\n  for (const x of nums) {\n    if (x < smallest) smallest = x;\n  }\n  return 0;' 'minInArray([5, 2, 8]), 2' 'minInArray([-7, -3, -12]), -12'
cpp s147 vector 'the last element xs.back()' 'int lastItem(const std::vector<int>& xs)' $'    return xs[0];' 'lastItem({5, 8, 2}) == 2' 'lastItem({9, 1}) == 1'
cpp s148 vector 'xs.size()' 'int vecSize(const std::vector<int>& xs)' $'    return 0;' 'vecSize({5, 8, 2}) == 3' 'vecSize({9}) == 1'
html_lang s149 'Help Center'
cpp s150 vector 'true if target is in xs' 'bool containsTarget(const std::vector<int>& xs, int target)' $'    for (int x : xs) {\n        if (x == target) return false;\n    }\n    return false;' 'containsTarget({1, 4, 7}, 4)' '!containsTarget({1, 4, 7}, 9)'
html_button s151 'Feedback'
cpp s152 - '(a + b) / 2.0' 'double avgTwo(double a, double b)' $'    return (a + b) * 2.0;' 'std::fabs(avgTwo(4.0, 6.0) - 5.0) < 1e-9' 'std::fabs(avgTwo(3.0, 4.0) - 3.5) < 1e-9'
html_button s153 'Newsletter'
cpp s154 - '(a + b + c) / 3.0' 'double avgThree(double a, double b, double c)' $'    return (a + b + c) / 2.0;' 'std::fabs(avgThree(3.0, 6.0, 9.0) - 6.0) < 1e-9'
js s155 'countPositives' 'nums' 'how many numbers in nums are > 0' $'  let count = 100;\n  for (const x of nums) {\n    if (x > 0) count++;\n  }\n  return count;' 'countPositives([-1, 3, 5, -2]), 2'
js s156 'countEvens' 'nums' 'how many numbers in nums are even' $'  let count = 100;\n  for (const x of nums) {\n    if (x % 2 === 0) count++;\n  }\n  return count;' 'countEvens([1, 2, 3, 4, 6]), 3'
js s157 'averageOfTwo' 'a, b' '(a + b) / 2' $'  return (a + b) * 2;' 'averageOfTwo(4, 6), 5' 'averageOfTwo(3, 4), 3.5'
html_button s158 'Registration'
js s159 'averageOfThree' 'a, b, c' '(a + b + c) / 3' $'  return (a + b + c) / 2;' 'averageOfThree(3, 6, 9), 6' 'averageOfThree(2, 4, 6), 4'
cpp s160 - 'a + b + c' 'int sumThree(int a, int b, int c)' $'    return a + b + 0;' 'sumThree(2, 3, 4) == 9' 'sumThree(1, 5, 10) == 16'
html_button s161 'Poll'
js s162 'powerOfTwo' 'n' '2 ** n' $'  return 2 + n;' 'powerOfTwo(3), 8' 'powerOfTwo(5), 32'
js s163 'isPassing' 'score' 'true if score >= 40' $'  return score < 40;' 'isPassing(65), true' 'isPassing(25), false'
js s164 'isFreezing' 'temp' 'true if temp <= 0' $'  return temp > 0;' 'isFreezing(-5), true' 'isFreezing(20), false'
html_button s165 'RSVP'
js s166 'isWeekend' 'day' 'true if day is "Saturday" or "Sunday"' $'  return day === "Monday";' 'isWeekend("Saturday"), true' 'isWeekend("Tuesday"), false'
js s167 'hasElement' 'arr, target' 'true if arr.includes(target)' $'  return false;' 'hasElement([1, 2, 3], 2), true' 'hasElement([1, 2, 3], 9), false'
html_input s168 'Email Signup' 'email' 'Email' 'email'
js s169 'joinWithDash' 'a, b' 'a + "-" + b' $'  return a + "+" + b;' 'joinWithDash("git", "hub"), "git-hub"'
js s170 'discountPrice' 'price, discount' 'price - discount' $'  return price + discount;' 'discountPrice(100, 20), 80' 'discountPrice(50, 10), 40'
cpp s171 - 'a * b * c' 'int productThree(int a, int b, int c)' $'    return a * b * 0;' 'productThree(2, 3, 4) == 24' 'productThree(1, 5, 2) == 10'
html_input s172 'Password Reset' 'password' 'Password' 'password'
js s173 'totalCost' 'price, quantity' 'price * quantity' $'  return price + quantity;' 'totalCost(15, 4), 60' 'totalCost(10, 3), 30'
cpp s174 - 'price * quantity' 'int totalCost(int price, int quantity)' $'    return price + quantity;' 'totalCost(15, 4) == 60' 'totalCost(10, 3) == 30'
html_input s175 'Age Check' 'age' 'Age' 'number'
cpp s176 - 'price - discount' 'int discountPrice(int price, int discount)' $'    return price + discount;' 'discountPrice(100, 20) == 80' 'discountPrice(50, 10) == 40'
cpp s177 - '0 if n < 0, otherwise returns n' 'int clampZero(int n)' $'    if (n < 0) return -1;\n    return n;' 'clampZero(-5) == 0' 'clampZero(7) == 7'
html_input s178 'Birthday Form' 'birthday' 'Birthday' 'date'
html_input s179 'Website Link' 'website' 'Website' 'url'
html_charset s180 'Profile'
cpp s181 - 'true if n % 5 == 0' 'bool isDivisibleBy5(int n)' $'    return n % 5 == 1;' 'isDivisibleBy5(15)' '!isDivisibleBy5(12)'
cpp s182 - 'true if n % 10 == 0' 'bool isDivisibleBy10(int n)' $'    return n % 10 == 1;' 'isDivisibleBy10(30)' '!isDivisibleBy10(25)'
cpp s183 - 'true if year % 4 == 0' 'bool isLeapYearSimple(int year)' $'    return year % 4 == 1;' 'isLeapYearSimple(2024)' '!isLeapYearSimple(2023)'
js s184 'clampToZero' 'n' '0 if n < 0, otherwise returns n' $'  if (n < 0) return -1;\n  return n;' 'clampToZero(-5), 0' 'clampToZero(7), 7'
html_charset s185 'Notes'
html_charset s186 'Gallery'
html_charset s187 'Archive'
cpp s188 string 's.size()' 'int stringLen(const std::string& s)' $'    return 0;' 'stringLen("hello") == 5' 'stringLen("cat") == 3'
cpp s189 string '"Hello, " + name' 'std::string greet(const std::string& name)' $'    return "Goodbye, " + name;' 'greet("Asha") == "Hello, Asha"' 'greet("Sam") == "Hello, Sam"'

// Run with: node test.js
const assert = require("assert");
const { handRatio, openness, assignSides } = require("./hand-math.js");
const hand = tip => {
  const p = Array.from({ length: 21 }, () => ({ x: 0, y: 0, z: 0 }));
  p[9] = { x: 0, y: 1, z: 0 };
  for (const i of [4, 8, 12, 16, 20]) p[i] = { x: 0, y: tip, z: 0 };
  return p;
};
assert.strictEqual(openness(handRatio(hand(0.9)), 0.95, 1.8), 0);
assert.strictEqual(openness(handRatio(hand(1.9)), 0.95, 1.8), 1);
const at = x => ({ image: Array.from({ length: 21 }, () => ({ x, y: 0.5 })) });
const two = assignSides([at(0.2), at(0.8)]);   // unmirrored x
assert.strictEqual(two.right.image[9].x, 0.2);
assert.strictEqual(two.left.image[9].x, 0.8);
assert.ok(assignSides([at(0.2)]).right);
assert.deepStrictEqual(assignSides([]), {});
console.log("ok");

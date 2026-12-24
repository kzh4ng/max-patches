// Pure functions, kept apart from the browser code so they can be tested.

// Mean fingertip-to-wrist distance divided by palm length.
function handRatio(p) {
  const d = (a, b) => Math.hypot(a.x - b.x, a.y - b.y, (a.z || 0) - (b.z || 0));
  const palm = d(p[0], p[9]);
  if (!palm) return 0;
  return [4, 8, 12, 16, 20].reduce((s, i) => s + d(p[0], p[i]), 0) / 5 / palm;
}

const clamp01 = v => Math.min(1, Math.max(0, v));

// 0 = fist, 1 = open hand.
function openness(ratio, fist, open) {
  return clamp01((ratio - fist) / Math.max(0.1, open - fist));
}

// Sides are as seen on the mirrored screen: two hands are ordered by position,
// a single hand is assigned by which half it is in. Input x is unmirrored.
function assignSides(hands) {
  const s = hands.map(h => ({ ...h, sx: 1 - h.image[9].x })).sort((a, b) => a.sx - b.sx);
  if (s.length >= 2) return { left: s[0], right: s[s.length - 1] };
  if (s.length === 1) return s[0].sx < 0.5 ? { left: s[0] } : { right: s[0] };
  return {};
}

if (typeof module !== "undefined") module.exports = { handRatio, openness, assignSides };

// Webcam -> MediaPipe hand landmarks -> one message per frame to Max:
//   hands <rightPresent> <rightHeight> <rightOpen> <leftPresent> <leftHeight> <leftOpen>
const CDN = "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14";
const MODEL = "https://storage.googleapis.com/mediapipe-models/hand_landmarker/hand_landmarker/float16/1/hand_landmarker.task";

const canvas = document.getElementById("view");
const ctx = canvas.getContext("2d");
const msg = document.getElementById("msg");

let fist = 0.95, open = 1.8;   // defaults, replaced by calibration
let latest = [];               // ratios of the hands in the last frame

const toMax = (...a) => { if (window.max) window.max.outlet(...a); };
const say = t => { msg.textContent = t; toMax("status", t); };

// Calibrate with whichever hands are visible.
if (window.max) window.max.bindInlet("calibrate", which => {
  if (!latest.length) return say("Calibrate: no hand visible");
  const r = latest.reduce((a, b) => a + b, 0) / latest.length;
  if (which === "fist") fist = r; else open = r;
  say(`Calibrated ${which}: ${r.toFixed(2)}`);
});

(async () => {
  try {
    const { HandLandmarker, FilesetResolver } = await import(CDN + "/vision_bundle.mjs");
    const files = await FilesetResolver.forVisionTasks(CDN + "/wasm");
    const tracker = await HandLandmarker.createFromOptions(files, {
      baseOptions: { modelAssetPath: MODEL, delegate: "GPU" },
      runningMode: "VIDEO",
      numHands: 2
    });
    const video = document.createElement("video");
    video.muted = true;
    video.playsInline = true;
    video.srcObject = await navigator.mediaDevices.getUserMedia({ video: { width: 640, height: 480 } });
    await video.play();
    say("Tracking. Show both hands.");

    let lastTime = -1;
    const frame = () => {
      requestAnimationFrame(frame);
      if (video.currentTime === lastTime) return;
      lastTime = video.currentTime;
      const res = tracker.detectForVideo(video, performance.now());

      ctx.save();                      // mirror, so it behaves like a mirror
      ctx.translate(canvas.width, 0);
      ctx.scale(-1, 1);
      ctx.drawImage(video, 0, 0, canvas.width, canvas.height);
      ctx.fillStyle = "#3f6";
      for (const hand of res.landmarks)
        for (const p of hand) ctx.fillRect(p.x * canvas.width - 3, p.y * canvas.height - 3, 6, 6);
      ctx.restore();

      const hands = res.landmarks.map((image, i) => ({ image, ratio: handRatio(res.worldLandmarks[i]) }));
      latest = hands.map(h => h.ratio);
      const sides = assignSides(hands);
      const values = h => h
        ? [1, clamp01(1 - h.image[9].y), openness(h.ratio, fist, open)]
        : [0, 0, 0];
      toMax("hands", ...values(sides.right), ...values(sides.left));
    };
    frame();
  } catch (e) {
    say(`Error: ${e.name}: ${e.message}`);
  }
})();

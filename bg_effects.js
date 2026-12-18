// --- 1. WebAssembly C-Compiled Background Visualizer Engine ---
const width = 1024;
const height = 1024;
const canvas = document.getElementById('canvas');
const ctx = canvas ? canvas.getContext('2d') : null;
const effectNameLabel = document.getElementById('effectName');
const cycleBtn = document.getElementById('cycleEffectBtn');

function make_environment(...envs) {
  return new Proxy(envs, {
    get(target, prop, receiver) {
      for (let env of envs) {
        if (env.hasOwnProperty(prop)) {
          return env[prop];
        }
      }
      return (...args) => { console.error("NOT IMPLEMENTED: " + prop, args); };
    }
  });
}

const effectNames = [
  "compute_waves",
  "compute_plasma",
  "compute_matrix",
  "compute_warped",
  "compute_starfield",
  "compute_tunnel"
];

let cycleNextEffect = () => { };

async function initWasmVisualizer(wasmInstance) {
  if (!ctx) return;
  const exports = wasmInstance.exports;

  const effects = [
    exports.compute_waves,
    exports.compute_plasma,
    exports.compute_matrix,
    exports.compute_warped,
    exports.compute_starfield,
    exports.compute_tunnel
  ];

  let effectIndex = Math.floor(Math.random() * effects.length);
  let activeRenderEffect = effects[effectIndex];

  function updateEffectLabel() {
    if (effectNameLabel) {
      effectNameLabel.textContent = effectNames[effectIndex % effectNames.length];
    }
  }
  updateEffectLabel();

  const bufferPtr = exports.get_buffer_pointer();
  exports.set_alpha(70); // Subtle backdrop opacity in WASM
  const byteLength = width * height * 4;
  const pixelArray = new Uint8ClampedArray(
    exports.memory.buffer,
    bufferPtr,
    byteLength
  );

  const imageData = new ImageData(pixelArray, width, height);

  let frame = 0;
  function loop() {
    activeRenderEffect(frame++);
    ctx.putImageData(imageData, 0, 0);
    requestAnimationFrame(loop);
  }

  cycleNextEffect = () => {
    effectIndex = (effectIndex + 1) % effects.length;
    activeRenderEffect = effects[effectIndex];
    updateEffectLabel();
  };

  if (cycleBtn) {
    cycleBtn.addEventListener('click', cycleNextEffect);
  }

  window.addEventListener('keyup', (e) => {
    if (e.code === 'Backquote') {
      e.preventDefault();
      cycleNextEffect();
    }
  });

  loop();
}

const libm = {
  "atan2f": Math.atan2,
  "cosf": Math.cos,
  "sinf": Math.sin,
  "sqrtf": Math.sqrt,
};

fetch('./renderer_in_c/renderer.wasm')
  .then(resp => {
    if (!resp.ok) throw new Error("WASM not found");
    return WebAssembly.instantiateStreaming(resp, { "env": make_environment(libm) });
  })
  .then(w0 => initWasmVisualizer(w0.instance))
  .catch(err => {
    console.warn("WASM Background Visualizer fallback active:", err);
    if (effectNameLabel) effectNameLabel.textContent = "fallback_static";
  });
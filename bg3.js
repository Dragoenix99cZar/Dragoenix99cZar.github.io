const WIDTH = 800;
const HEIGHT = 600;
let currentEffect = 0;

const effectNameLabel = document.getElementById('effectName');
const cycleBtn = document.getElementById('cycleEffectBtn');

let cycleNextEffect = () => { }; 

async function init() {
    const { instance } = await WebAssembly.instantiateStreaming(fetch('./effects/effects.wasm'));
    const { memory, get_buffer_ptr, compute_effect } = instance.exports;

    const bufferPtr = get_buffer_ptr();
    const pixelView = new Uint8Array(memory.buffer, bufferPtr, WIDTH * HEIGHT * 4);

    const canvas = document.getElementById('canvas');
    const gl = canvas.getContext('webgl2');

    const vsSource = `#version 300 es
    in vec2 a_position;
    out vec2 v_texCoord;
    void main() {
        gl_Position = vec4(a_position, 0.0, 1.0);
        v_texCoord = vec2(a_position.x * 0.5 + 0.5, 0.5 - a_position.y * 0.5);
    }
    `;

    const fsSource = `#version 300 es
    precision mediump float;
    in vec2 v_texCoord;
    uniform sampler2D u_image;
    out vec4 outColor;
    void main() {
        outColor = texture(u_image, v_texCoord);
    }
    `;

    const compileShader = (type, src) => {
    const shader = gl.createShader(type);
    gl.shaderSource(shader, src);
    gl.compileShader(shader);
    return shader;
    };

    const program = gl.createProgram();
    gl.attachShader(program, compileShader(gl.VERTEX_SHADER, vsSource));
    gl.attachShader(program, compileShader(gl.FRAGMENT_SHADER, fsSource));
    gl.linkProgram(program);
    gl.useProgram(program);

    const quadVertices = new Float32Array([
    -1.0, -1.0,  1.0, -1.0, -1.0,  1.0,
    -1.0,  1.0,  1.0, -1.0,  1.0,  1.0,
    ]);

    const positionBuffer = gl.createBuffer();
    gl.bindBuffer(gl.ARRAY_BUFFER, positionBuffer);
    gl.bufferData(gl.ARRAY_BUFFER, quadVertices, gl.STATIC_DRAW);

    const posLoc = gl.getAttribLocation(program, 'a_position');
    gl.enableVertexAttribArray(posLoc);
    gl.vertexAttribPointer(posLoc, 2, gl.FLOAT, false, 0, 0);

    const texture = gl.createTexture();
    gl.bindTexture(gl.TEXTURE_2D, texture);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
    gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, WIDTH, HEIGHT, 0, gl.RGBA, gl.UNSIGNED_BYTE, null);

    let frame = 0;
    function renderLoop() {
        compute_effect(currentEffect, frame++);
        gl.texSubImage2D(gl.TEXTURE_2D, 0, 0, 0, WIDTH, HEIGHT, gl.RGBA, gl.UNSIGNED_BYTE, pixelView);
        gl.drawArrays(gl.TRIANGLES, 0, 6);
        updateEffectLabel();
        requestAnimationFrame(renderLoop);
    }

    const effectNames = [
        "Plasma",
        "Tunnel Vortex",
        "Mandelbrot Zoom",
        "Doom Fire"
    ];


    cycleNextEffect = () => {
        currentEffect = (currentEffect + 1) % effectNames.length;
        updateEffectLabel();
    };

    function updateEffectLabel() {
        if (effectNameLabel) {
            effectNameLabel.textContent = effectNames[currentEffect % effectNames.length];
        }
    } 
    
    if (cycleBtn) {
        cycleBtn.addEventListener('click', cycleNextEffect);
    }

    renderLoop();
}



init();
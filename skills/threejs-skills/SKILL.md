---
name: threejs-skills
description: "Build, optimize, and debug 3D web experiences with Three.js, React Three Fiber (R3F), GLSL shaders, PBR materials, lighting, post-processing, glTF asset pipelines, physics, interactions, and WebXR (18 verified Three.js domain skills)."
---

# Three.js, WebGL, Shaders, R3F & WebXR Skills (`CloudAI-X/threejs-skills`)

Verified, source-checked suite of **18 Three.js & 3D web engineering skills** covering core scenes, geometry, PBR materials, lighting/shadows, GLSL/TSL shaders, post-processing, React Three Fiber (R3F), glTF asset pipelines, physics, audio, WebXR, and 60fps performance optimization.

## How to Use

Before writing or debugging Three.js / R3F / WebGL / WebGPU / shader code, load the matching domain skill(s) from `references/<skill>/SKILL.md` so you use current, verified Three.js APIs (avoiding deprecated geometry/encoding/renderer properties) and proper disposal/resize patterns.

## Complete 3D Domain Index (18 Skills)

- **[threejs-animation](references/threejs-animation/SKILL.md)** — Keyframe, skeletal and morph-target animation, procedural motion and clip blending, on WebGL or with WebGPU and TSL. Use when animating objects, playing glTF animations, posin
- **[threejs-asset-pipeline](references/threejs-asset-pipeline/SKILL.md)** — Shrinking glTF assets for three.js with gltf-transform: inspect, validate and optimize commands, Draco, meshopt and quantization, KTX2, WebP and AVIF textures, the loader setu
- **[threejs-audio](references/threejs-audio/SKILL.md)** — Sound in three.js: background music, positional 3D audio with falloff and direction, the browser autoplay rule, overlapping effects, filters, fades and audio-reactive visuals,
- **[threejs-exporters](references/threejs-exporters/SKILL.md)** — Saving three.js content to files in the browser: glTF and GLB, STL for 3D printing, USDZ for iPhone AR, OBJ, PLY, HDR render targets and screenshots, with downloads, on WebGL 
- **[threejs-fundamentals](references/threejs-fundamentals/SKILL.md)** — Three.js scene setup: scenes and fog, cameras, the renderer and tone mapping, the animation loop, object hierarchies, transforms, core math and cleanup, on WebGL or with WebGP
- **[threejs-geometry](references/threejs-geometry/SKILL.md)** — Creating and shaping three.js geometry: built-in shapes, 3D text, vertex buffers and attributes, merging, instancing, batching, point clouds and lines, on WebGL or with WebGPU
- **[threejs-interaction](references/threejs-interaction/SKILL.md)** — Picking with raycasting, camera controls, transform gizmos, drag, hover and box selection for three.js, identical under WebGL and WebGPU. Use when handling mouse, touch or key
- **[threejs-labels](references/threejs-labels/SKILL.md)** — Labels, tooltips and embedded HTML in three.js scenes: flat and 3D-transformed DOM overlays, canvas-text sprites, hiding labels behind objects, clicks and cleanup, on WebGL or
- **[threejs-lighting](references/threejs-lighting/SKILL.md)** — Light types and physical units, shadow maps, HDR environment lighting, light probes, and lighting performance, on WebGL or with WebGPU and TSL. Use when adding or tuning light
- **[threejs-loaders](references/threejs-loaders/SKILL.md)** — Loading three.js assets: glTF with Draco, meshopt and KTX2 compression, other model formats, textures, HDR and EXR environments, progress, caching, cloning and disposal. Use w
- **[threejs-materials](references/threejs-materials/SKILL.md)** — Choosing and configuring three.js materials - unlit, diffuse, specular, PBR, toon, point and line materials - shared properties like blending and stencil, environment response
- **[threejs-performance](references/threejs-performance/SKILL.md)** — Measuring and optimizing three.js speed: render statistics, memory counters, fewer draw calls via merging, instancing, batching and LOD, fill rate, shadows, CPU work per frame
- **[threejs-physics](references/threejs-physics/SKILL.md)** — Physics for three.js with Rapier: rigid bodies, colliders from meshes and models, fixed-step loops with interpolation, instanced bodies, forces, collision events, ray casts an
- **[threejs-postprocessing](references/threejs-postprocessing/SKILL.md)** — Three.js post-processing: composer pass chains, built-in renderer effects, and the WebGPU/TSL node pipeline — bloom, depth of field, ambient occlusion, custom screen effects. 
- **[threejs-react-three-fiber](references/threejs-react-three-fiber/SKILL.md)** — Building three.js scenes from React with React Three Fiber and drei: renderer setup, the scene graph as JSX, frame-loop, state and loading hooks, pointer events, and adaptive 
- **[threejs-shaders](references/threejs-shaders/SKILL.md)** — Custom GLSL vertex and fragment shaders: uniforms, varyings, shader chunks, extending built-in materials, instanced attributes, plus the same effects as node materials with TS
- **[threejs-textures](references/threejs-textures/SKILL.md)** — Three.js textures: image loading, color spaces, UV channels and transforms, texture types from canvas to HDR and KTX2, render targets, texture memory. Use when working with im
- **[threejs-webxr](references/threejs-webxr/SKILL.md)** — VR and AR in three.js with WebXR: session buttons, headset camera rigs, controllers and hands, pointing, grabbing, teleporting, AR surface placement and comfort settings, on W

## Production 3D Guardrails
- Always cap `renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2))` and dispose geometries, materials, textures, and render targets on unmount.
- Respect `prefers-reduced-motion: reduce` and pause `requestAnimationFrame` loops when off-screen (`IntersectionObserver`) or when `document.visibilityState === 'hidden'` so 3D canvases never drain CPU/GPU or block LCP.
- Compress glTF/GLB assets (`gltf-transform` / Draco / Meshopt / KTX2) per `threejs-asset-pipeline` and `threejs-loaders`.

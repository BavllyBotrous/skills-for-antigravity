---
name: video
description: "End-to-end narrated video production router (41 bundled skills): voiceover TTS (edge-tts with Egyptian Arabic ar-EG-SalmaNeural/ar-EG-ShakirNeural, Azure/OpenAI/ElevenLabs), Arabic RTL captions, HyperFrames HTML-to-video, conversational video editing (video-use & Manim), single-command FFmpeg CLI (ffmpeg-skill@5.6.0), Remotion, Motion Canvas, Manim, MoviePy, Three.js, audio mixing, vertical Shorts/Reels, and video QA."
---

# Narrated Video Production Skills (`video`)

Unified video production router combining **41 bundled sub-skills** across:
- **Custom Voiceover & Arabic RTL Guides** (**2 skills**): `edge-tts-voiceover` and `arabic-rtl-captions`
- **HyperFrames HTML-to-Video Suite** (`heygen-com/hyperframes`, Apache-2.0 — **10 skills**)
- **Agent Video Editing & Production Suite** (`iamaanahmad/agents-video-editing-skills`, MIT — **26 skills**)
- **Conversational Video Editing & Manim** (`browser-use/video-use`, MIT — **2 skills**; requires `ELEVENLABS_API_KEY`, paid external service)
- **Single-Command FFmpeg CLI** (`kajisho5/ffmpeg-skill`, MIT — **1 skill**; pinned `npx -y ffmpeg-skill@5.6.0`)

## Quick Workflow Routing

For an end-to-end narrated video, load sub-skills in pipeline order:

| Stage | When You Need... | Load Sub-Skill(s) |
| --- | --- | --- |
| **1. Plan** | Brief, script, scene list, frame/duration budget | [`video-planning`](references/agents-video-editing-skills/video-planning/SKILL.md) |
| **2. Voiceover** | Free neural TTS incl. Egyptian Arabic (`ar-EG-SalmaNeural`, `ar-EG-ShakirNeural`) + word timings | [`edge-tts-voiceover`](references/edge-tts-voiceover/SKILL.md) |
| **2b. Voiceover (Alt)** | ElevenLabs, OpenAI TTS, Kokoro, Piper, recorded voice prep | [`voiceover-tts`](references/agents-video-editing-skills/voiceover-tts/SKILL.md) |
| **3. Captions** | Arabic RTL captions, bidi isolation, Cairo/Tajawal shaping, ASS/Remotion burn-in | [`arabic-rtl-captions`](references/arabic-rtl-captions/SKILL.md) |
| **3b. Captions (General)** | Whisper / faster-whisper transcription, general SRT/VTT/ASS | [`captions-subtitles`](references/agents-video-editing-skills/captions-subtitles/SKILL.md) |
| **4. Visuals (HTML)** | Deterministic HTML/CSS/JS video, blocks, Figma-to-video, reverse-engineering | [`hyperframes`](references/hyperframes/hyperframes/SKILL.md), [`hyperframes-registry`](references/hyperframes/hyperframes-registry/SKILL.md) |
| **4b. Visuals (Code/3D)** | React (Remotion), TypeScript (Motion Canvas), Python (MoviePy/Manim), 3D (Three.js/Blender) | [`remotion-programmatic-video`](references/agents-video-editing-skills/remotion-programmatic-video/SKILL.md), [`moviepy-python-video`](references/agents-video-editing-skills/moviepy-python-video/SKILL.md), [`manim-technical-animation`](references/agents-video-editing-skills/manim-technical-animation/SKILL.md), [`manim-video`](references/video-use/skills/manim-video/SKILL.md) |
| **5. Audio & Edit** | FFmpeg cuts/joins, single-command edits, conversational multi-take editing, music ducking, `-16 LUFS` | [`ffmpeg-essentials`](references/agents-video-editing-skills/ffmpeg-essentials/SKILL.md), [`ffmpeg-skill`](references/ffmpeg-skill/SKILL.md), [`video-use`](references/video-use/SKILL.md), [`audio-mixing`](references/agents-video-editing-skills/audio-mixing/SKILL.md) |
| **6. Export & QA** | 9:16 Shorts/Reels reframing, platform codecs, frame/audio verification | [`vertical-shorts`](references/agents-video-editing-skills/vertical-shorts/SKILL.md), [`platform-export`](references/agents-video-editing-skills/platform-export/SKILL.md), [`video-qa`](references/agents-video-editing-skills/video-qa/SKILL.md) |

## Production Non-Negotiables

1. **Audio-First Timing**: Generate per-scene voiceovers first, probe exact durations with `ffprobe`, then derive scene frame counts so visuals never drift from narration.
2. **Arabic RTL Shaping**: Never use raw FFmpeg `drawtext` or per-letter `<span>` splits for Arabic; always render through `libass` (HarfBuzz + FriBidi) or Chromium (Remotion / HyperFrames) with `dir="rtl"`, `letter-spacing: 0`, and Unicode bidi isolation.
3. **Unofficial TTS Guardrail**: `edge-tts` is an unofficial wrapper with no SLA — use Azure AI Speech (exact same `ar-EG-SalmaNeural` / `ar-EG-ShakirNeural` voices), OpenAI TTS, ElevenLabs, or Google Cloud TTS for SLA-backed production pipelines.
4. **Paid External Upload Approval (`video-use`)**: `video-use` requires `ELEVENLABS_API_KEY` (paid external service for ElevenLabs Scribe transcription) — **ALWAYS obtain explicit user approval before uploading any audio or video file**.
5. **Pinned CLI (`ffmpeg-skill`)**: When invoking via `npx`, always use the pinned version `npx -y ffmpeg-skill@5.6.0` (never unpinned `@latest`).
6. **Always QA Before Delivery**: Probe resolution/fps/codecs/LUFS and visually inspect extracted frames (especially Arabic captions and 9:16 safe zones) with `video-qa`.

---

## Part A — Voiceover & Arabic RTL Captions (2 Skills)

- **[edge-tts-voiceover](references/edge-tts-voiceover/SKILL.md)** — Narrated voiceovers with `rany2/edge-tts` (CLI & Python), Egyptian Arabic voices (`ar-EG-SalmaNeural`, `ar-EG-ShakirNeural`), `WordBoundary` timing for synced captions, retry handling, unofficial-service warning, and production fallbacks (Azure AI Speech, OpenAI TTS, ElevenLabs, Google Cloud TTS).
- **[arabic-rtl-captions](references/arabic-rtl-captions/SKILL.md)** — Audio-synced Arabic RTL captions: `edge-tts` / Whisper / Faster-Whisper timestamps, SRT/VTT/ASS/JSON formats, Unicode bidi isolation (`dir="rtl"`, RLE/PDF, LRI/PDI, `<bdi>`), Cairo/Tajawal/IBM Plex Sans Arabic/Noto Sans Arabic shaping, and FFmpeg `libass` / Remotion / HyperFrames burn-in patterns.

---

## Part B — HyperFrames HTML-to-Video (`heygen-com/hyperframes`, Apache-2.0 — 10 Skills)

License: [Apache-2.0](references/hyperframes/LICENSE). Heavy media/font binaries stripped; pure playbooks and templates retained.

- **[hyperframes](references/hyperframes/hyperframes/SKILL.md)** — Read first to make, edit, animate, or render any HTML-to-video project with HyperFrames (render contract, work loop, launch films, explainers, charts, vertical clips, captions).
- **[hyperframes-cli](references/hyperframes/hyperframes-cli/SKILL.md)** — HyperFrames CLI: scaffold, check frames, edit timelines, preview, render, share, project history, and failure recovery.
- **[hyperframes-registry](references/hyperframes/hyperframes-registry/SKILL.md)** — ~450 ready-made editable HyperFrames blocks and components (transitions, overlays, titles, kinetic type, captions, charts, map overlays, 3D, camera moves).
- **[media-use](references/hyperframes/media-use/SKILL.md)** — Source or generate music, SFX, images, icons, logos, voiceover, avatars, transcripts, cutouts, color grades, and mixed audio for HyperFrames.
- **[figma](references/hyperframes/figma/SKILL.md)** — Bring Figma designs, brand tokens, components, and storyboard frames into HyperFrames as reconstructed motion.
- **[remotion-to-hyperframes](references/hyperframes/remotion-to-hyperframes/SKILL.md)** — Port existing Remotion, Motion Canvas, Lottie, Three.js, p5.js, Manim, After Effects, or Blender work into HyperFrames with frame-by-frame verification.
- **[reverse-any-video](references/hyperframes/reverse-any-video/SKILL.md)** — Rebuild any reference video file as an editable HyperFrames project, checked frame-by-frame against the original.
- **[slideshow](references/hyperframes/slideshow/SKILL.md)** — Build live interactive HyperFrames slideshows with fragment reveals, branching hotspots, and presenter mode (`hyperframes present`).
- **[style-sampling](references/hyperframes/style-sampling/SKILL.md)** — Create a new episode in a proven video style (Collage Explainer, Finance Explainer, Animated Science, 3D Brand, 3D True Crime).
- **[agent-wrapped](references/hyperframes/community/agent-wrapped/SKILL.md)** — Community skill for generating editable HyperFrames year-in-review / Wrapped videos from local agent history or notes.

---

## Part C — Video Editing, FFmpeg, Programmatic Video & Delivery (`iamaanahmad/agents-video-editing-skills`, MIT — 26 Skills)

License: [MIT](references/agents-video-editing-skills/LICENSE) (see also [NOTICE.md](references/agents-video-editing-skills/NOTICE.md)).

### Planning, Routing & QA
- **[video-editing-router](references/agents-video-editing-skills/video-editing-router/SKILL.md)** — General entry point for choosing between coding, 3D, generative video, desktop editing, audio, and delivery routes.
- **[video-planning](references/agents-video-editing-skills/video-planning/SKILL.md)** — Brief, narration script, scene list, voiceover timing, frame counts, and asset checklists before production.
- **[motion-design-craft](references/agents-video-editing-skills/motion-design-craft/SKILL.md)** — Durations, easing, springs, staggering, read time for on-screen text, beat grids, transitions, and avoiding generic AI-looking motion.
- **[video-qa](references/agents-video-editing-skills/video-qa/SKILL.md)** — Probe resolution, fps, duration, codecs, loudness/clipping, detect black frames/silence, build contact sheets, and verify playback compatibility.

### Voiceover, Audio & Captions
- **[voiceover-tts](references/agents-video-editing-skills/voiceover-tts/SKILL.md)** — Generate and time narration with ElevenLabs, OpenAI TTS, Kokoro, Piper, Fish Speech, Chatterbox, or recorded voice prep.
- **[captions-subtitles](references/agents-video-editing-skills/captions-subtitles/SKILL.md)** — Transcribe speech with Whisper, faster-whisper, or whisper.cpp; write and burn in styled SRT/VTT/ASS captions.
- **[audio-mixing](references/agents-video-editing-skills/audio-mixing/SKILL.md)** — Mix voiceover, background music, and SFX: ducking under speech, fades, LUFS loudness normalization, and noise reduction.
- **[audiocraft-audio-generation](references/agents-video-editing-skills/audiocraft-audio-generation/SKILL.md)** — Generate local scores, musical beds, and sound effects with Meta AudioCraft (MusicGen / AudioGen).
- **[demucs-stem-separation](references/agents-video-editing-skills/demucs-stem-separation/SKILL.md)** — Separate vocals, drums, bass, and accompaniment stems with Demucs for remixing and cleanup.
- **[tonejs-programmatic-audio](references/agents-video-editing-skills/tonejs-programmatic-audio/SKILL.md)** — Compose timeline-synchronized browser music, synths, and SFX with Tone.js.

### Programmatic, 3D & Generative Video
- **[remotion-programmatic-video](references/agents-video-editing-skills/remotion-programmatic-video/SKILL.md)** — Build videos as React code with Remotion (compositions, sequences, springs, interpolation, audio sync, data-driven props, MP4 render).
- **[hyperframes-html-video](references/agents-video-editing-skills/hyperframes-html-video/SKILL.md)** — Concise guide to HTML-authored seekable video with HyperFrames (pair with Part B for full official HyperFrames playbooks).
- **[motion-canvas-video](references/agents-video-editing-skills/motion-canvas-video/SKILL.md)** — TypeScript-driven explanatory vector animations with Motion Canvas and its live timeline editor.
- **[moviepy-python-video](references/agents-video-editing-skills/moviepy-python-video/SKILL.md)** — Pure-Python video composition with moviepy 2.x (text overlays, lower thirds, cutting, joining, audio, single-file `build.py`).
- **[manim-technical-animation](references/agents-video-editing-skills/manim-technical-animation/SKILL.md)** — Mathematical, scientific, and technical explainer animations with Manim Community Edition.
- **[threejs-video-scenes](references/agents-video-editing-skills/threejs-video-scenes/SKILL.md)** — Browser-based WebGL 3D scenes, camera moves, and procedural motion graphics with Three.js.
- **[blender-video-production](references/agents-video-editing-skills/blender-video-production/SKILL.md)** — 3D modeling, lighting, camera animation, compositing, and rendering in Blender / Blender Python API.
- **[comfyui-ai-video](references/agents-video-editing-skills/comfyui-ai-video/SKILL.md)** — Local node-based AI image and video generation workflows in ComfyUI (including Wan 2.2).

### Editing, Capture, Assets & Delivery
- **[ffmpeg-essentials](references/agents-video-editing-skills/ffmpeg-essentials/SKILL.md)** — Core FFmpeg and `ffprobe` recipes for trimming, joining, converting, resizing, compressing, speed changes, fades, audio extraction, and GIFs.
- **[screen-recording-demos](references/agents-video-editing-skills/screen-recording-demos/SKILL.md)** — Scripted Playwright browser demos, cursor/zoom polish, speed ramps, dead-time trimming, and narration sync.
- **[desktop-video-editing](references/agents-video-editing-skills/desktop-video-editing/SKILL.md)** — Visual timeline workflows in OpenCut and lossless trims with LosslessCut.
- **[video-footage-sourcing](references/agents-video-editing-skills/video-footage-sourcing/SKILL.md)** — Acquire authorized source footage and openly licensed references locally with `yt-dlp`.
- **[rembg-background-cutouts](references/agents-video-editing-skills/rembg-background-cutouts/SKILL.md)** — Local image background removal with `rembg` for transparent video overlays and compositing.
- **[vertical-shorts](references/agents-video-editing-skills/vertical-shorts/SKILL.md)** — 9:16 vertical clips for YouTube Shorts, Instagram Reels, and TikTok (smart reframing, blurred fill, safe zones, hooks, caption placement).
- **[thumbnails](references/agents-video-editing-skills/thumbnails/SKILL.md)** — Extract best frames with FFmpeg, composite text/logos, and build contact sheets and poster frames.
- **[platform-export](references/agents-video-editing-skills/platform-export/SKILL.md)** — Export masters for YouTube, Shorts, X, LinkedIn, Instagram, TikTok, and web embeds with correct codecs, bitrates, and loudness.

---

## Part D — Conversational Video Editing & Manim (`browser-use/video-use`, MIT — 2 Skills)

License: [MIT](references/video-use/LICENSE). *(Demo banner excluded; includes `install.md`, `pyproject.toml`, `helpers/`, and `skills/manim-video/`.)*

> **Mandatory Paid External Service & Upload Approval (`video-use`)**
> - `video-use` requires **`ELEVENLABS_API_KEY`** and uses **ElevenLabs Scribe (a paid external service)** for transcription.
> - **ALWAYS ask for and receive explicit user approval before uploading any audio or video file** to ElevenLabs or any external service.

- **[video-use](references/video-use/SKILL.md)** ([install.md](references/video-use/install.md) | [pyproject.toml](references/video-use/pyproject.toml)) — Conversation-driven video editing: word-level transcription (`helpers/transcribe.py`), packed transcripts, multi-take EDL selection, color grading, PTS-shifted overlays, burned subtitles, and self-eval verification.
- **[manim-video](references/video-use/skills/manim-video/SKILL.md)** — Production pipeline for 3Blue1Brown-style mathematical and technical animations with Manim Community Edition (`references/`, `scripts/setup.sh`).

---

## Part E — Single-Command FFmpeg CLI (`kajisho5/ffmpeg-skill`, MIT — 1 Skill)

License: [MIT](references/ffmpeg-skill/LICENSE) *(includes MIT attribution to `browser-use/video-use`)*. Always invoke via pinned **`npx -y ffmpeg-skill@5.6.0`** (verified npm release `5.6.0`).

- **[ffmpeg-skill](references/ffmpeg-skill/SKILL.md)** — One-call video and audio editing (`npx -y ffmpeg-skill@5.6.0`) with self-verification: trim, join, crossfade, 9:16 face-tracking crop, captions, loudness, noise/hum cleanup, speed ramps, redaction, and multi-take editorial workflows.

---

## External Upstream Resources (Link Only — Not Bundled)

- **Official Remotion Agent Skills** — [remotion-dev/skills](https://github.com/remotion-dev/skills) *(not bundled because the repository contains no `LICENSE` file and is generated from the `remotion-dev/remotion` monorepo under the custom Remotion License)*. Install directly in your project with `npx remotion skills add`, `npx skills add remotion-dev/skills`, or `gh skill install remotion-dev/skills`, or use the bundled MIT [`remotion-programmatic-video`](references/agents-video-editing-skills/remotion-programmatic-video/SKILL.md) skill above.
- **OpenMontage** — [calesthio/OpenMontage](https://github.com/calesthio/OpenMontage) *(link only — not bundled because upstream is licensed under **AGPL-3.0**)*.
- **edge-tts** — [rany2/edge-tts](https://github.com/rany2/edge-tts) *(LGPLv3 tool; CLI/Python usage documented in [`edge-tts-voiceover`](references/edge-tts-voiceover/SKILL.md), library source not bundled)*.

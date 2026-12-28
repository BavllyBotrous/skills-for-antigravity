---
name: edge-tts-voiceover
description: "Generate narrated voiceovers and synced subtitles using rany2/edge-tts (CLI and Python), including Egyptian Arabic neural voices (ar-EG-SalmaNeural, ar-EG-ShakirNeural), word-boundary timing, retry handling, and production TTS fallbacks."
---

# Voiceover Generation with `edge-tts`

> **Unofficial Service Notice**: [`edge-tts`](https://github.com/rany2/edge-tts) (LGPLv3; `srt.py` MIT) is an **unofficial, reverse-engineered wrapper** around Microsoft Edge's online Read Aloud TTS service. It carries **no SLA**, can break if Microsoft changes its endpoints or headers, and may rate-limit or drop connections under bulk load or from datacenter/VPN IPs. Use it for prototyping, personal projects, or local batch drafts, and switch to an official TTS API for mission-critical production pipelines (see [Production Fallbacks](#production-fallbacks)).

## Installation

`edge-tts` requires Python 3.8+ and needs no API key:

```bash
# Recommended: install as a standalone CLI tool or run ephemerally with uv
uv tool install edge-tts
# Or run without installing:
uvx edge-tts --text "Hello, world!" --write-media hello.mp3

# Inside a Python project:
uv add edge-tts        # or: pip install edge-tts
```

## Egyptian Arabic Voices (and Voice Discovery)

Microsoft's Edge neural voice catalog includes two high-quality Egyptian Arabic voices:

| Voice ID | Gender | Locale | Best For |
| --- | --- | --- | --- |
| `ar-EG-SalmaNeural` | Female | Egyptian Arabic (`ar-EG`) | Explainers, tutorials, warm conversational narration |
| `ar-EG-ShakirNeural` | Male | Egyptian Arabic (`ar-EG`) | Documentaries, tech breakdowns, authoritative narration |

List all available voices or filter for Arabic locales:

```bash
edge-tts --list-voices | grep -i -A 3 "ar-EG"
edge-tts --list-voices | grep -i "^Name: ar-"
```

## CLI Usage

### Basic Synthesis + Synced SRT Subtitles

```bash
# Egyptian Arabic female voice with sentence-level SRT
edge-tts \
  --voice ar-EG-SalmaNeural \
  --text "أهلاً بكم في الفيديو ده! النهارده هنتكلم عن إنتاج الفيديوهات بالذكاء الاصطناعي." \
  --write-media scene01.mp3 \
  --write-subtitles scene01.srt

# Egyptian Arabic male voice reading from a UTF-8 script file
edge-tts \
  --voice ar-EG-ShakirNeural \
  --file script_scene01.txt \
  --write-media scene01.mp3 \
  --write-subtitles scene01.srt
```

### Verified CLI Options

| Flag | Default | Purpose |
| --- | --- | --- |
| `-t`, `--text` | — | Text to synthesize (mutually exclusive with `--file` / `--list-voices`). |
| `-f`, `--file` | — | Read UTF-8 text from a file path (use `-` for stdin). |
| `-v`, `--voice` | `en-US-EmmaMultilingualNeural` | Neural voice ID (e.g. `ar-EG-SalmaNeural`, `ar-EG-ShakirNeural`). |
| `--rate` | `+0%` | Speaking speed adjustment (e.g. `+10%`, `-15%`). |
| `--pitch` | `+0Hz` | Pitch adjustment (e.g. `+5Hz`, `-5Hz`). |
| `--volume` | `+0%` | Volume adjustment (e.g. `+10%`, `-10%`). |
| `--write-media` | stdout | Output audio file path (MP3). |
| `--write-subtitles` | none | Output SRT subtitle file path (or `-` for stderr). |
| `--proxy` | none | HTTP/HTTPS proxy URL for TTS and voice list requests. |
| `--no-progress` | off | Suppress the stderr progress bar (recommended in scripts/CI). |
| `-l`, `--list-voices` | off | Print all available voices and exit. |

> **Important CLI Gotchas**
> 1. **Negative values MUST use `=`**: Write `--rate=-10% --pitch=-5Hz` (NOT `--rate -10%`), otherwise `argparse` misreads the negative value as a flag.
> 2. **No custom SSML**: `edge-tts` does **not** support custom SSML tags (`<break>`, `<prosody>`, `<emphasis>`), because the Edge endpoint only accepts the SSML generated internally by Microsoft Edge. Control pacing with punctuation, line breaks, `--rate`, or per-scene audio concatenation with FFmpeg silence padding.

## Word-Boundary Timing (Synced Captions & Karaoke)

The CLI writes sentence-level SRT cues by default. For **word-level timestamps** (needed for Shorts/Reels karaoke highlights or Remotion/HyperFrames frame-accurate captions), use the Python API with `boundary="WordBoundary"`:

```python
import asyncio
import json
import edge_tts

TEXT = "أهلاً بكم! النهارده هنبني فيديو احترافي بالذكاء الاصطناعي."
VOICE = "ar-EG-SalmaNeural"


async def generate_with_word_timings(
    text: str,
    voice: str,
    mp3_path: str,
    srt_path: str,
    words_json_path: str,
    rate: str = "+0%",
    pitch: str = "+0Hz",
) -> None:
    communicate = edge_tts.Communicate(
        text,
        voice,
        rate=rate,
        pitch=pitch,
        boundary="WordBoundary",
    )
    submaker = edge_tts.SubMaker()
    words: list[dict] = []

    with open(mp3_path, "wb") as audio_out:
        async for chunk in communicate.stream():
            if chunk["type"] == "audio":
                audio_out.write(chunk["data"])
            elif chunk["type"] == "WordBoundary":
                submaker.feed(chunk)
                # offset & duration are in 100-nanosecond ticks
                start_ms = round(chunk["offset"] / 10_000)
                duration_ms = round(chunk["duration"] / 10_000)
                words.append(
                    {
                        "text": chunk["text"],
                        "startMs": start_ms,
                        "endMs": start_ms + duration_ms,
                    }
                )

    with open(srt_path, "w", encoding="utf-8") as srt_out:
        srt_out.write(submaker.get_srt())

    with open(words_json_path, "w", encoding="utf-8") as json_out:
        json.dump(words, json_out, ensure_ascii=False, indent=2)


asyncio.run(
    generate_with_word_timings(
        TEXT, VOICE, "scene01.mp3", "scene01_words.srt", "scene01_words.json"
    )
)
```

> Pair the resulting `scene01_words.json` / `scene01.srt` with [`arabic-rtl-captions`](../arabic-rtl-captions/SKILL.md) for proper RTL bidi isolation, Arabic font shaping, and burn-in.

## Reliability, Retries & Video Pipeline Hygiene

From `edge-tts` upstream troubleshooting:

1. **`ConnectionClosedBeforeAudio`** (subclass of `NoAudioReceived`): Temporary voice overload, rate limiting, or IP throttling. `Communicate` auto-retries twice (`max_retries=2`, `retry_delay=1.0`). Increase retries (`max_retries=4, retry_delay=2.0`) and **bound concurrency** (e.g. `asyncio.Semaphore(2)`) for multi-scene scripts.
2. **`IncompleteAudio`**: Connection dropped mid-stream. Retry the whole scene with a **new** `Communicate` instance (an instance can only be streamed once).
3. **`NoAudioReceived` (no audio returned / blank text)**: Never send empty or control-character-only strings; strip whitespace first. If a specific character or symbol breaks a voice, rewrite or spell it out.
4. **Per-Scene Audio Workflow**:
   - Generate **one MP3 per scene** (`scene_01.mp3`, `scene_02.mp3`, ...) so you can re-roll a single line without re-timing the whole video.
   - Measure exact duration with `ffprobe -v error -show_entries format=duration -of csv=p=0 scene_01.mp3` before calculating Remotion/HyperFrames frame counts.
   - Normalize narration loudness to `-16 LUFS` (web/social) using FFmpeg `loudnorm` before mixing with background music (see [`audio-mixing`](../agents-video-editing-skills/audio-mixing/SKILL.md)).

## Production Fallbacks

When you need an **SLA, commercial reliability, custom SSML, or high-volume batch synthesis**, switch to an official provider:

| Provider | Arabic / Egyptian Arabic Support | Why Choose It |
| --- | --- | --- |
| **Azure AI Speech (SDK / REST API)** | Exact same `ar-EG-SalmaNeural` & `ar-EG-ShakirNeural` voices | **Drop-in production upgrade** for `edge-tts` — same voice quality, full SSML (`<break>`, `<prosody>`, `<mstts:express-as>`), official word-boundary events, and Microsoft SLA. |
| **OpenAI Audio API (`gpt-4o-mini-tts` / `tts-1-hd`)** | Strong multilingual & Arabic support | Simple REST API, steerable tone/instructions; pair with `openai-skills` → `speech`. |
| **ElevenLabs** | Multilingual v2 / Flash v2.5 (Arabic + Egyptian dialect cloning) | Highest expressiveness, custom voice cloning, word-level alignment timestamps. |
| **Google Cloud Text-to-Speech** | WaveNet / Neural2 / Chirp 3 HD (`ar-XA` & multilingual) | Enterprise SLA, SSML support, generous GCP integration. |

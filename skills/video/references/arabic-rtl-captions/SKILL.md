---
name: arabic-rtl-captions
description: "Create, time, style, and burn in Arabic right-to-left (RTL) captions synced to audio: word/sentence timestamps (edge-tts, Whisper, Faster-Whisper), SRT/VTT/ASS formats, Unicode bidi isolation, Arabic typography/shaping (HarfBuzz/libass & Chromium), and Remotion/HyperFrames/FFmpeg burn-in patterns."
---

# Arabic RTL Captions Synced to Audio

Arabic captions fail silently in naive video pipelines: letters disconnect (`م ر ح ب ا`), lines render backwards, trailing punctuation jumps to the wrong side, and mixed Arabic + English/numbers scramble. Follow this playbook for crisp, properly shaped, audio-synced RTL captions.

## 1. Generating Audio-Synced Timestamps

Choose the timestamp source that matches how the audio was produced:

| Audio Source | Recommended Tool | Output | Notes |
| --- | --- | --- | --- |
| **Synthesized via `edge-tts`** | `edge-tts --write-subtitles` (sentence SRT) or Python `Communicate(..., boundary="WordBoundary")` | Exact word-level JSON / SRT | Zero transcription errors or ASR drift; see [`edge-tts-voiceover`](../edge-tts-voiceover/SKILL.md). |
| **Recorded human voice / external TTS** | **Faster-Whisper** (`large-v3` or `turbo`) with `language="ar", word_timestamps=True` | Word-level JSON / SRT / VTT | Fast on CPU/GPU; review Egyptian dialect spellings (`هـ` vs `ة`, `ي` vs `ى`). |
| **Tight karaoke alignment on recorded audio** | **WhisperX** (Whisper + wav2vec2 forced alignment) | Frame-accurate word timings | Best when word highlights must lock tightly to fast speech. |

### Faster-Whisper Example (Arabic Word Timestamps)

```python
from faster_whisper import WhisperModel

model = WhisperModel("large-v3", device="auto", compute_type="int8")
segments, _ = model.transcribe(
    "narration.wav",
    language="ar",
    word_timestamps=True,
    vad_filter=True,
)
for seg in segments:
    for w in seg.words:
        print(f"{w.start:.3f} -> {w.end:.3f}: {w.word}")
```

## 2. Subtitle Format Selection

| Format | Best For | RTL & Styling Capability |
| --- | --- | --- |
| **SRT (`.srt`)** | YouTube/LinkedIn sidecar uploads, simple players | Plain text only; relies on Unicode directional marks (`\u200F`, `\u202B`/`\u202C`) for punctuation order. |
| **WebVTT (`.vtt`)** | HTML5 `<track>` web players | Supports CSS `::cue` styling and `direction: rtl; unicode-bidi: plaintext;`. |
| **ASS (`.ass`)** | **FFmpeg hard-burn** (`libass`) | Full typography, outline/shadow/box, exact `\pos()`, `\an2` alignment, and `\kf` karaoke highlights with HarfBuzz shaping. |
| **Word-Level JSON** | **Remotion / HyperFrames** (Chromium render) | Full HTML/CSS/React animations, spring pop-ins, active-word pills, and native Chromium HarfBuzz + ICU bidi rendering. |

## 3. RTL Bidirectional (Bidi) Handling

### HTML / CSS (Remotion, HyperFrames, WebVTT)

Always set explicit RTL direction and isolate mixed LTR spans (English brand names, version numbers, URLs, code):

```html
<div
  dir="rtl"
  lang="ar"
  style="
    direction: rtl;
    unicode-bidi: plaintext;
    text-align: center;
    font-family: 'Cairo', 'IBM Plex Sans Arabic', sans-serif;
  "
>
  استخدم <bdi dir="ltr">Remotion 4.0</bdi> لإنتاج فيديوهات احترافية!
</div>
```

### Plain-Text SRT / ASS (Unicode Directional Controls)

Without explicit directional marks, trailing punctuation (`!`, `.`, `؟`) jumps to the **right** edge instead of the visual end (left edge) of an Arabic line, and mixed English tokens reorder unpredictably:

- **Wrap each RTL line** with **RLE** (`\u202B`) ... **PDF** (`\u202C`) (broadest compatibility in `libass` and legacy players) or **RLI** (`\u2067`) ... **PDI** (`\u2069`) (modern Unicode isolate).
- **Anchor trailing punctuation** by placing an **RLM** (`\u200F`) immediately after punctuation if needed, or wrapping the whole cue in `\u202B...\u202C`.
- **Isolate embedded LTR segments** (English words, numbers with symbols like `24/7`, `v2.1`) with **LRI** (`\u2066`) ... **PDI** (`\u2069`) or **LRE** (`\u202A`) ... **PDF** (`\u202C`).
- **Use Arabic punctuation** consistently: Arabic comma `،` (`\u060C`), Arabic question mark `؟` (`\u061F`), Arabic semicolon `؛` (`\u061B`).
- **Be consistent with numerals**: Pick either Western digits (`0-9`, common in tech/Egypt) or Eastern Arabic-Indic digits (`٠-٩`) and stick to one across the entire video.

```python
RLE, PDF = "\u202b", "\u202c"
LRI, PDI = "\u2066", "\u2069"

def wrap_rtl_caption(line: str) -> str:
    return f"{RLE}{line.strip()}{PDF}"
```

## 4. Arabic Font Selection & Shaping Rules

### Recommended Broadcast & Social Arabic Fonts

| Font | Style | Weights for Video | Notes |
| --- | --- | --- | --- |
| **Cairo** | Geometric modern sans | `700` (Bold), `800` (ExtraBold) | Top choice for Egyptian/Arab tech & YouTube Shorts; very legible at small sizes. |
| **Tajawal** | Rounded humanist sans | `700`, `800` | Friendly, clean proportions for explainers and educational content. |
| **IBM Plex Sans Arabic** | Editorial / technical sans | `600`, `700` | Crisp pairing with Latin tech terms (`IBM Plex Sans` / `IBM Plex Mono`). |
| **Noto Sans Arabic** | Neutral universal sans | `700`, `800` | Broadest Unicode/diacritic (tashkeel) coverage; ideal safe fallback. |

### Shaping & Ligature Non-Negotiables

1. **NEVER use FFmpeg `drawtext` for Arabic** unless you explicitly pre-shape text — `drawtext` renders Arabic letters **disconnected and reversed** by default.
2. **Always use `libass` (HarfBuzz + FriBidi) in FFmpeg** or **Chromium** (Remotion / HyperFrames), both of which natively perform Arabic contextual shaping and `لا` ligatures.
3. **NEVER split an Arabic word into per-letter `<span>` elements** (e.g. for typewriter/letter-by-letter animation). Splitting characters breaks cursive joining! Always animate/highlight at the **whole-word** level (`<span>` per space-delimited word).
4. **Avoid `letter-spacing` on Arabic text**: Any non-zero CSS `letter-spacing` breaks cursive connections between adjacent Arabic glyphs! Keep `letter-spacing: 0`.

## 5. Burn-In & Rendering Patterns

### Pattern A — FFmpeg + ASS (`libass` with HarfBuzz Shaping)

Create a UTF-8 `.ass` file (with BOM optional, UTF-8 required):

```ini
[Script Info]
ScriptType: v4.00+
PlayResX: 1080
PlayResY: 1920
WrapStyle: 0

[V4+ Styles]
Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding
Style: ArabicDefault,Cairo,68,&H00FFFFFF,&H0000FFFF,&H00000000,&H80000000,-1,0,0,0,100,100,0,0,1,4,2,2,80,80,320,178

[Events]
Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text
Dialogue: 0,0:00:00.20,0:00:02.40,ArabicDefault,,0,0,0,,‫أهلاً بكم في الفيديو ده!‬
```

> Note `Encoding = 178` (Arabic charset hint), `Spacing = 0` (never break Arabic joining!), and `MarginV = 320` on `1080x1920` (keeps captions above TikTok/Reels/Shorts bottom UI safe zone).

Burn in with FFmpeg, pointing `fontsdir` to a folder containing `Cairo-Bold.ttf` if not installed system-wide:

```bash
ffmpeg -i input.mp4 \
  -vf "ass=captions.ass:fontsdir=./fonts" \
  -c:v libx264 -crf 18 -preset medium -pix_fmt yuv420p \
  -c:a copy \
  output_captioned.mp4
```

### Pattern B — Remotion / HyperFrames (Chromium Native RTL + Word Highlight)

Load Cairo via `@remotion/google-fonts/Cairo` (Remotion) or local `@font-face` WOFF2 (HyperFrames), group word timings into short 3–5 word pages (max 2 lines), and highlight the active word **without** splitting characters:

```tsx
import {loadFont} from '@remotion/google-fonts/Cairo';
import {useCurrentFrame, useVideoConfig} from 'remotion';

const {fontFamily} = loadFont('normal', {weights: ['700', '800'], subsets: ['arabic', 'latin']});

type WordTiming = {text: string; startMs: number; endMs: number};

export const ArabicCaptions: React.FC<{words: WordTiming[]}> = ({words}) => {
  const frame = useCurrentFrame();
  const {fps} = useVideoConfig();
  const nowMs = (frame / fps) * 1000;

  return (
    <div
      dir="rtl"
      lang="ar"
      style={{
        fontFamily,
        fontSize: 64,
        fontWeight: 800,
        lineHeight: 1.45,
        letterSpacing: 0, // MUST stay 0 for Arabic cursive joining
        textAlign: 'center',
        direction: 'rtl',
        unicodeBidi: 'plaintext',
        padding: '16px 32px',
      }}
    >
      {words.map((w, i) => {
        const active = nowMs >= w.startMs && nowMs <= w.endMs;
        return (
          <span
            key={i}
            style={{
              display: 'inline',
              color: active ? '#FFE600' : '#FFFFFF',
              textShadow: '0 4px 12px rgba(0,0,0,0.85)',
              marginLeft: '0.28em',
            }}
          >
            {w.text}
          </span>
        );
      })}
    </div>
  );
};
```

## 6. Arabic Caption QA Checklist

Before delivering any Arabic captioned video, extract 3–5 sample frames (`ffmpeg -ss <t> -i out.mp4 -frames:v 1 check.png`) and visually verify:

- [ ] **Connected letters**: No disconnected glyphs (`ا ل س ل ا م`) and `لا` ligatures render properly.
- [ ] **Reading order**: First spoken word appears on the **right**; punctuation (`!`, `؟`, `.`) sits on the **left**.
- [ ] **Mixed LTR tokens**: English product names, numbers, and acronyms read left-to-right inside the RTL sentence without reordering adjacent Arabic words.
- [ ] **Zero `letter-spacing`**: No gaps inside Arabic words.
- [ ] **Safe zones**: On 9:16 vertical video (`1080x1920`), captions sit above the bottom `300–360px` UI overlay zone and inside `80px` left/right margins.
- [ ] **Line length & pacing**: 3–6 words per cue (1–2 lines max) so viewers can read comfortably at speaking pace.

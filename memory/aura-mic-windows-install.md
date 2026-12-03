---
name: aura-mic-windows-install
description: aura-mic (github.com/DusanCar-sudo/aura-mic, master) installed 2026-12-03 on the xyzc Windows machine at C:\Users\xyzc\aura-mic; npm install + tsc clean, npm li
metadata:
  type: project
---

aura-mic (github.com/DusanCar-sudo/aura-mic, master) installed 2026-12-03 on the xyzc Windows machine at C:\Users\xyzc\aura-mic; npm install + tsc clean, npm link makes global `aura-mic` (shims in C:\Users\xyzc\AppData\Roaming\npm). STT now uses Groq Whisper when GROQ_API_KEY is set (User-scope env has a valid 56-char key; copied into C:\Users\xyzc\aura-mic\.env). Local (uncommitted) changes: src/transcribe.ts rewritten with provider pick (AURA_MIC_STT=groq|elevenlabs override, Groq preferred, model GROQ_STT_MODEL or whisper-large-v3-turbo, endpoint /openai/v1/audio/transcriptions) + os.tmpdir() fix; src/env.ts path bug fixed ('../../.env' → '../.env' — .env never loaded before, verified by test); src/index.ts: both STT key gates accept Groq, `help` command added. E2E verified: transcribe of a generated tone WAV hit Groq successfully. Still Linux-only/other-provider: record.ts (pw-record/parec/arecord) and inject.ts (wtype/xdotool) — live mic dictation needs a Windows ffmpeg-dshow port; speak/voices need an ElevenLabs key (none on machine); chat/models need DEEPINFRA_API_KEY (not set). test-tone2.wav left in repo root (gitignored *.wav). HANDOFF.md in repo says: on Linux the hotkey runs aura-code's dic.js, not this package; command conceptually stays `dic`-family.

# Storyreel: local story-to-video
## Setup (Windows, NVIDIA GPU)
1. Install ComfyUI (Windows portable or desktop, from comfy.org) and start it on port 8188. The desktop app may use another port: set the COMFY_URL environment variable.
2. Put these in ComfyUI/models/checkpoints:
   - sd_xl_base_1.0.safetensors (huggingface.co/stabilityai/stable-diffusion-xl-base-1.0)
   - svd_xt.safetensors (huggingface.co/stabilityai/stable-video-diffusion-img2vid-xt; accept the licence first)
   Read both licences. SVD's community licence has conditions for commercial use.
3. Run install.bat, then start.bat. stop.bat stops the server (ComfyUI is separate).
Other SDXL / SVD checkpoints: set IMAGE_MODEL / VIDEO_MODEL. Other model families need new graphs in app.py.

## Hardware
Modes are picked from VRAM: 15 GB+ performance, 9 GB+ balanced, below that low. Guidance only: 8 GB or more is advisable; low mode may still run out of memory. Expect many hours for a 5 minute video on mid-range cards.

## How motion works
SVD makes about 2-4 s per scene. It is played forward and back, looped to the scene length, with a slow zoom and fade. SVD ignores text motion instructions.

## Not included
React/Node (plain HTML, so no package.json), AI script analysis (scenes are split by sentence), locked face consistency (only your character text is reused), automatic scene titles, subtitles, music, separate library/queue pages, cross-fades, CPU/AMD detection tuning.

## Length
Durations are a target. A short script gives long, looping scenes: use about 130-150 words per minute of video. Narration can make it longer. Narration needs a Windows voice for your script's language.

## Troubleshooting
- Missing model: check Models and hardware page and the exact filename, restart ComfyUI.
- Out of memory: close other GPU apps, start ComfyUI with --lowvram, then press Generate or resume.
- Interrupted: reopen the project and press Generate or resume.
- Projects are in the data folder. Back it up to keep them.

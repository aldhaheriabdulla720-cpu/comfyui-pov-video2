# ComfyUI POV Video (Wan 2.1) — RunPod Serverless

This repo bakes a Wan 2.1 **image-to-video** ComfyUI workflow into a RunPod serverless worker.
- Output: **WEBM video** (fileId available via RunPod Files API)
- Placeholders: `{{PROMPT}}`, `{{NEGATIVE_PROMPT}}`, `{{SEED}}`, `{{WIDTH}}`, `{{HEIGHT}}`, `{{FRAMES}}`, `{{FPS}}`

## Deploy (RunPod)
1. Create **New Serverless Endpoint → GitHub repo**.
2. Branch: `main` • Dockerfile: `Dockerfile` • Build Context: `.`
3. Deploy. No credentials needed if repo is public.

## Invoke
POST `https://api.runpod.ai/v2/<ENDPOINT_ID>/run`

```json
{
  "input": {
    "prompt": {
      "PROMPT": "POV: running on a beach at sunrise, cinematic lighting",
      "NEGATIVE_PROMPT": "blurry, extra limbs, text watermark",
      "SEED": 123456789,
      "WIDTH": 720,
      "HEIGHT": 1280,
      "FRAMES": 120,
      "FPS": 24
    }
  }
}
```

The worker loads the baked workflow and substitutes the placeholders from `input.prompt`.

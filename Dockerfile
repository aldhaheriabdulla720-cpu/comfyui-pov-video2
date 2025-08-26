# Use the official RunPod ComfyUI serverless worker
FROM ghcr.io/runpod/worker-comfyui:latest

# Copy our workflow into the standard ComfyUI workflows folder
COPY wan_pov_video.json /workspace/comfyui/input/workflows/wan_pov_video.json

# Set default workflow path so the worker loads it if none is passed
ENV DEFAULT_WORKFLOW_PATH=/workspace/comfyui/input/workflows/wan_pov_video.json

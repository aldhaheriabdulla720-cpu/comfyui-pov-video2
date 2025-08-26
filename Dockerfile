FROM comfyanonymous/comfyui:latest

WORKDIR /workspace

# (Optional) copy example workflow so it's available in the container
COPY wan_pov_video.json /workspace/wan_pov_video.json

# Expose ComfyUI port
EXPOSE 8188

# Start ComfyUI normally (web UI + API)
CMD ["python", "main.py", "--listen", "0.0.0.0", "--port", "8188"]

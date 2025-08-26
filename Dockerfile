FROM comfyanonymous/comfyui:latest

WORKDIR /workspace

# Copy your workflow into the container
COPY wan_pov_video.json /workspace/wan_pov_video.json

# Install RunPod SDK
RUN pip install runpod

# Expose ComfyUI port
EXPOSE 8188

# Add handler
COPY handler.py /workspace/handler.py

# Run worker instead of plain ComfyUI
CMD ["python", "handler.py"]

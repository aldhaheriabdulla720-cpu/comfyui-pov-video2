FROM comfyanonymous/comfyui:latest

WORKDIR /workspace

COPY wan_pov_video.json /workspace/wan_pov_video.json

EXPOSE 8188

CMD ["python", "main.py", "--listen", "0.0.0.0", "--port", "8188"]

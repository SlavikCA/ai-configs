### run docker locally:

# First, run "deadload" on Vast.

D_OPTIONS="-d \
 --device=nvidia.com/gpu=0 \
 -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
 -v /var/lib/docker/.cache/huggingface/hub:/root/.cache/huggingface/hub"

# NVIDIA_DRIVER_CAPABILITIES
# video    | NVENC/NVDEC hardware transcode (ffmpeg, Jellyfin)
# graphics | OpenGL/Vulkan/EGL rendering, 3D, remote desktops

# nvidia-ctk cdi list

LLM="--host 0.0.0.0  --port 8080  --api-key fursov --temp 1.0"

IMAGE="ghcr.io/ggml-org/llama.cpp:server-cuda13"
sudo docker pull $IMAGE

# DEFAULTS:
# --top-p 0.95
# --top-k 40
# --temp 0.80
# --min-p 0.05
# --presence_penalty 0.00
# --repeat-penalty 1.00


sudo docker run $D_OPTIONS --name ubuntu24 \
  nvidia/cuda:13.3.0-devel-ubuntu24.04 \
  nvidia-smi -L

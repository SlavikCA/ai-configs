### run docker locally:

# First, run "dead" load on Vast.

D_OPTIONS="-d --rm \
 --device=nvidia.com/gpu=all \
 -e NVIDIA_DRIVER_CAPABILITIES=compute,utility \
 -v /var/lib/docker/.cache/huggingface/hub:/root/.cache/huggingface/hub"

# NVIDIA_DRIVER_CAPABILITIES
# video    | NVENC/NVDEC hardware transcode (ffmpeg, Jellyfin)
# graphics | OpenGL/Vulkan/EGL rendering, 3D, remote desktops

# nvidia-ctk cdi list

sudo docker run $D_OPTIONS --name ubuntu24 \
  nvidia/cuda:13.3.0-devel-ubuntu24.04 \
  nvidia-smi -L

sudo docker run $D_OPTIONS \
 -p 3000:3000 -p 9000:9000 \
 --name flux2-dev camenduru/tostui-flux-2-dev

# run LLAMA:

IMAGE="ghcr.io/ggml-org/llama.cpp:server-cuda13"

# DEFAULTS:
# --top-p 0.95
# --top-k 40
# --temp 0.80
# --min-p 0.05

LLM="--host 0.0.0.0  --port 8080  --api-key fursov --temp 1.0"

# https://huggingface.co/unsloth/Qwen3.8-27B-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf unsloth/Qwen3.8-27B-GGUF:UD-Q8_K_XL \
   --ctx-size 260000

# https://huggingface.co/bartowski/orcarouter_Qwen3.8-27B-Uncensored-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   --spec-type draft-mtp \
   -hf bartowski/orcarouter_Qwen3.8-27B-Uncensored-GGUF:Q8_0 \
   --ctx-size 100000

sudo docker run --name llama $D_OPTIONS --memory=85g --memory-swap=85g -p 8080:8080 $IMAGE $LLM \
    --threads 10 \
    --ctx-size 131072 \
    -hf unsloth/Qwen3.8-Flash-Next-GGUF:UD-Q4_K_XL 


# https://huggingface.co/BoldingBuilds/orcarouter_GLM-5.3-Flash-Uncensored-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf BoldingBuilds/orcarouter_GLM-5.3-Flash-Uncensored-GGUF:IQ3_XXS \
   --ctx-size 65536 \
   --threads 10 \
   --batch-size 4096 \
   --ubatch-size 4096 \
   --no-mmproj


# https://huggingface.co/orcarouter/Qwen3.8-Flash-Next-Uncensored-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf orcarouter/Qwen3.8-Flash-Next-Uncensored-GGUF:IQ4_XS-MTP \
   --kv-unified-per-slot 196608 --parallel 4 --cache-type-k q8_0 --cache-type-v q8_0 \
   --repeat-penalty 1.1 \
   --cache-ram 65536 \
   --threads 10 \
   --batch-size 4096 \
   --ubatch-size 4096 \
   --no-mmproj \
   --n-gpu-layers-draft 0
# MTP not yet ready:  
# https://github.com/ggml-org/llama.cpp/pull/30592

# https://huggingface.co/orcarouter/Qwen3.8-27B-Uncensored-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf orcarouter/Qwen3.8-27B-Uncensored-GGUF:Q8_0 \
   --kv-unified-per-slot 190000 --parallel 4 --cache-type-k q8_0 --cache-type-v q8_0 \
   --repeat-penalty 1.1 \
   --cache-ram 65536 \
   --threads 10 \
   --batch-size 4096 \
   --ubatch-size 4096 \
   --no-mmproj \
   --fit off \
   --gpu-layers all \
   --spec-type draft-mtp

# https://huggingface.co/unsloth/medgemma-2-26B-A4B-it-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf unsloth/medgemma-2-26B-A4B-it-GGUF:Q8_K_XL \
   --ctx-size 120000 \
   --threads 2 \
   --fit off \
   --top-k 64 \
   --gpu-layers all
# on 32GB VRAM, 120k context

sudo docker logs -f llama

sudo docker stop llama

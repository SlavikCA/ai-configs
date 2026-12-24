# https://huggingface.co/bartowski/orcarouter_Qwen3.8-27B-Uncensored-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   --spec-type draft-mtp \
   -hf bartowski/orcarouter_Qwen3.8-27B-Uncensored-GGUF:Q8_0 \
   --ctx-size 100000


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
sudo docker run --name medgemma2 $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf unsloth/medgemma-2-26B-A4B-it-GGUF:Q8_K_XL \
   --ctx-size 120000 \
   --threads 2 \
   --fit off \
   --top-k 64 \
   --gpu-layers all
# on 32GB VRAM, 120k context


# https://huggingface.co/unsloth/Muse-Glimmer-1.5-30B-GGUF
sudo docker run --name gpu0-glimmer30B $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf unsloth/Muse-Glimmer-1.5-30B-GGUF:Q4_K_XL \
   --ctx-size 400000 \
   --top-k 64 \
   --temp 1.0 \
   --threads 2 \
   --batch-size 4096 \
   --ubatch-size 4096 \
   --fit off \
   --spec-type draft-dflash \
   --gpu-layers all
# PP 2000
# TG  100    (  54 without DFlash)
# VRAM 32GB  (-3GB without DFlash)


# https://huggingface.co/AtomicChat/Muse-Glimmer-1.5-30B-Uncensored-GGUF
sudo docker run --name gpu0-glimmer30B $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf AtomicChat/Muse-Glimmer-1.5-30B-Uncensored-GGUF:Q8_0 \
   --ctx-size 400000 \
   --top-k 64 \
   --temp 1.0 \
   --threads 2 \
   --batch-size 4096 \
   --ubatch-size 4096 \
   --image-max-tokens 4096 \
   --fit off \
   --spec-type draft-dflash2 \
   --gpu-layers all
# PP 2800 t/s
# TG   70 t/s
# VRAM 46.4 GB

sudo docker logs -f gpu0-glimmer30B
sudo docker stop    gpu0-glimmer30B
sudo docker rm      gpu0-glimmer30B

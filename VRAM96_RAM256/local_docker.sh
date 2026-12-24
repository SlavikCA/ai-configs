# https://huggingface.co/unsloth/Qwen3.8-27B-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf unsloth/Qwen3.8-27B-GGUF:UD-Q8_K_XL \
   --ctx-size 260000

# https://huggingface.co/bartowski/orcarouter_Qwen3.8-27B-Uncensored-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   --spec-type draft-mtp \
   -hf bartowski/orcarouter_Qwen3.8-27B-Uncensored-GGUF:Q8_0 \
   --ctx-size 100000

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


sudo docker run --name llama $D_OPTIONS --memory=85g --memory-swap=85g -p 8080:8080 $IMAGE $LLM \
    --threads 10 \
    --ctx-size 131072 \
    -hf unsloth/Qwen3.8-Flash-Next-GGUF:UD-Q4_K_XL 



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

# https://huggingface.co/ggml-org/Qwen4-35B-A3B-GGUF
sudo docker run --name qwen4-a3b $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf ggml-org/Qwen4-35B-A3B-GGUF:Q8_0 \
   --ctx-size 770770 \
   --top-k 20 \
   --min-p 0.0 \
   --threads 2 \
   --batch-size 4096 \
   --ubatch-size 4096 \
   --fit off \
   --gpu-layers all

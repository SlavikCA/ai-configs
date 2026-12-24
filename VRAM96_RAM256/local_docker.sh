# https://huggingface.co/BoldingBuilds/orcarouter_GLM-5.3-Flash-Uncensored-GGUF
sudo docker run --name llama $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf BoldingBuilds/orcarouter_GLM-5.3-Flash-Uncensored-GGUF:IQ3_XXS \
   --ctx-size 65536 \
   --threads 10 \
   --batch-size 4096 \
   --ubatch-size 4096 \
   --no-mmproj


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

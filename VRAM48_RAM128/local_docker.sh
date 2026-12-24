# https://huggingface.co/unsloth/medgemma-2-26B-A4B-it-GGUF
sudo docker run --name gpu0-medgemma2 $D_OPTIONS -p 8080:8080 $IMAGE $LLM \
   -hf unsloth/medgemma-2-26B-A4B-it-GGUF:Q8_K_XL \
   --ctx-size 260000 \
   --threads 2 \
   --fit off \
   --top-k 64 \
   --image-max-tokens 1120 \
   --batch-size 2048 \
   --ubatch-size 2048 \
   --gpu-layers all
# PP 4000 t/s
# TG  140 t/s
# VRAM 36.4 GB
sudo docker logs -f gpu0-medgemma2
sudo docker stop    gpu0-medgemma2
sudo docker rm      gpu0-medgemma2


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

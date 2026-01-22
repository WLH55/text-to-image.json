# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.1-base

# install custom nodes into comfyui (first node with --mode remote to fetch updated cache)
# Could not resolve custom node: CheckpointLoaderSimple (unknown registry, no aux_id provided)
# Could not resolve custom node: EmptyLatentImage (unknown registry, no aux_id provided)
# Could not resolve custom node: CLIPTextEncode (unknown registry, no aux_id provided)
# Could not resolve custom node: CLIPTextEncode (unknown registry, no aux_id provided)
# Could not resolve custom node: KSampler (unknown registry, no aux_id provided)
# Could not resolve custom node: VAEDecode (unknown registry, no aux_id provided)
# Could not resolve custom node: SaveImage (unknown registry, no aux_id provided)

# download models into comfyui
RUN comfy model download --url https://huggingface.co/Comfy-Org/stable-diffusion-v1-5-archive/resolve/main/v1-5-pruned-emaonly-fp16.safetensors --relative-path models/checkpoints --filename v1-5-pruned-emaonly-fp16.safetensors

# copy all input data (like images or videos) into comfyui (uncomment and adjust if needed)
# COPY input/ /comfyui/input/

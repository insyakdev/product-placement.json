# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.1-base

# install custom nodes into comfyui (first node with --mode remote to fetch updated cache)
RUN comfy node install --exit-on-fail comfyui_controlnet_aux@1.1.3 --mode remote
RUN comfy node install --exit-on-fail comfyui-kjnodes@1.3.4
RUN comfy node install --exit-on-fail comfyui-rmbg@3.0.0
RUN comfy node install --exit-on-fail sdxl_prompt_styler
# Could not resolve unknown_registry node Reroute (no aux_id provided) - skipped

# download models into comfyui
RUN comfy model download --url https://github.com/xinntao/Real-ESRGAN/releases/download/v0.1.0/RealESRGAN_x4plus.pth --relative-path models/upscale_models --filename RealESRGAN_x4plus.pth
RUN comfy model download --url https://huggingface.co/xinsir/controlnet-union-sdxl-1.0/resolve/main/diffusion_pytorch_model_promax.safetensors --relative-path models/controlnet/sdxl/controlnet-union-sdxl-1.0 --filename diffusion_pytorch_model_promax.safetensors
RUN comfy model download --url https://huggingface.co/RunDiffusion/Juggernaut-XL-v9/resolve/main/Juggernaut-XL_v9_RunDiffusionPhoto_v2.safetensors --relative-path models/checkpoints/sdxl --filename Juggernaut-XL_v9_RunDiffusionPhoto_v2.safetensors

# RUN # Could not find URL for sdxl/Juggernaut-XL_v9_RunDiffusionPhoto_v2.safetensors

# copy all input data (like images or videos) into comfyui (uncomment and adjust if needed)
# COPY input/ /comfyui/input/

FROM python:3.10-slim
USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
         git \
         ffmpeg \
    && rm -rf /var/lib/apt/lists/*
RUN git clone https://github.com/comfyanonymous/ComfyUI.git /app/ComfyUI
WORKDIR /app/ComfyUI
RUN pip install --no-cache-dir -r requirements.txt
ENV CLI_ARGS="--cpu --host 0.0.0.0 --port 8188"
EXPOSE 8188
CMD ["python", "main.py"]

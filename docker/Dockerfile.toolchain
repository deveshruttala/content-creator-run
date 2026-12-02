# Generic media toolchain image: FFmpeg, Node.js LTS, Python 3, Go, two free text-to-speech engines (edge-tts and
# Kokoro-82M on CPU) and a few CLI tools.
# It contains no application code, no prompts and no secrets. The code to run is fetched at run time and built inside the container.
FROM golang:1.26-bookworm AS go

FROM node:22-bookworm-slim
ENV DEBIAN_FRONTEND=noninteractive \
    PATH=/usr/local/go/bin:/root/go/bin:$PATH \
    GOFLAGS=-buildvcs=false \
    PIP_BREAK_SYSTEM_PACKAGES=1
RUN apt-get update \
 && apt-get install -y --no-install-recommends ffmpeg python3 python3-pip git curl jq ca-certificates fonts-dejavu-core espeak-ng \
 && pip3 install --no-cache-dir edge-tts soundfile \
 && pip3 install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu \
 && pip3 install --no-cache-dir kokoro \
    https://github.com/explosion/spacy-models/releases/download/en_core_web_sm-3.8.0/en_core_web_sm-3.8.0-py3-none-any.whl \
 && python3 -c "from kokoro import KPipeline; p = KPipeline(lang_code='a', repo_id='hexgrad/Kokoro-82M'); list(p('ok', voice='af_heart'))" \
 && rm -rf /var/lib/apt/lists/*
COPY --from=go /usr/local/go /usr/local/go
WORKDIR /work

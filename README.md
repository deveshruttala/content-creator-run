# content-creator-run

A runner for rendering and publishing jobs. It is triggered by its owner, fetches the job runner code from a separate private repository at a pinned revision using a read-only credential, runs a single command inside a standard media-tooling container (FFmpeg, Node, Python, Go), and exits. Nothing is stored in this repository by jobs.

This repository intentionally contains only the runner workflow definitions, a toolchain Dockerfile and a safety check script.

## Status

The workflow definitions in `.github/workflows-disabled/` are disabled: every line is commented out with a `#| ` prefix, so GitHub does not run anything. `scripts/enable-workflows.sh` removes the prefix and writes them to `.github/workflows/`.

## How a run happens

1. The owner's scheduler (for example a Cloudflare Worker) sends a `workflow_dispatch` to `run.yml` with a task name.
2. The workflow builds or pulls the image from `Dockerfile`, fetches the private code at a pinned commit, and runs the task in the container.
3. Results go to the owner's storage; the runner keeps nothing.

To try the image locally: `docker build -t cc-run . && docker run --rm -it cc-run bash`.

## Files

| Path | What it is |
| --- | --- |
| `Dockerfile` | generic media tooling image, no application code |
| `.github/workflows-disabled/run.yml` | disabled: on a dispatch from the owner's scheduler, fetch the private code at a pinned commit and run one task (drain media, discover, learn or backup); render queued jobs |
| `.github/workflows-disabled/build-toolchain.yml` | disabled: build and publish the toolchain image |
| `.github/workflows/guard.yml` | live: run the safety check on every push |
| `scripts/public-safe-check` | scans for secrets and content that must not be public; run it before every commit |
| `scripts/enable-workflows.sh` | enables the disabled workflows |

See `AGENTS.md` for contribution rules.

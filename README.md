# ollama-base

This is a ollama base image which contains two small preloaded models:

* llama3.2:1b - https://ollama.com/library/llama3.2
* nomic-embed-text - https://ollama.com/library/nomic-embed-text

## Build

Locally: `podman build -t ollama-image:dev .`

CI builds daily and on every push to `main` or `dev`, and publishes to `ghcr.io/marck/ollama-image`. An image with a critical vulnerability that has a fix is not pushed ([shared actions](https://github.com/Marck/actions)).

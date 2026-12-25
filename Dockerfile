FROM docker.io/ollama/ollama:0.40.26

# Security fixes published after the base image
RUN apt-get update && apt-get upgrade -y --no-install-recommends && rm -rf /var/lib/apt/lists/*

RUN nohup bash -c "ollama serve &" && sleep 20 && \
        ollama pull llama3.2:1b && \
        ollama pull nomic-embed-text && \
    mv /root/.ollama/models / && \
    chmod -R og+r /models && \
    rm -rf /root/.ollama

ADD run.sh /

EXPOSE 11434

ENTRYPOINT [ "/run.sh" ]
CMD [ "serve" ]

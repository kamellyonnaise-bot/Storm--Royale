FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip ca-certificates libfontconfig1
RUN curl -sSL -o /tmp/g.zip https://github.com/godotengine/godot/releases/download/4.5.1-stable/Godot_v4.5.1-stable_linux.x86_64.zip && unzip /tmp/g.zip -d /tmp && mv /tmp/Godot_v4.5.1-stable_linux.x86_64 /usr/local/bin/godot
COPY Storm-Royale-SERVEUR.zip /tmp/jeu.zip
RUN unzip -q /tmp/jeu.zip -d /srv
WORKDIR /srv/storm-royale
RUN godot --headless --import
CMD ["godot", "--headless", "--", "--server", "--min=2", "--wait=30"]

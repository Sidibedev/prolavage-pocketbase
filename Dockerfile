# Dockerfile
FROM alpine:3.19
WORKDIR /app

# ---- Choisis la version de PocketBase à pinner ----
ARG PB_VER=0.22.10

RUN apk add --no-cache curl unzip ca-certificates && \
    curl -L -o pb.zip https://github.com/pocketbase/pocketbase/releases/download/v${PB_VER}/pocketbase_${PB_VER}_linux_amd64.zip && \
    unzip pb.zip -d /app && rm pb.zip && \
    chmod +x /app/pocketbase && \
    adduser -D app && chown -R app /app

USER app

# Dossier persistant (base de données)
VOLUME ["/pb_data"]

# Render fournit $PORT, mais on expose 8080 dans le conteneur
EXPOSE 8080

# On écoute sur 0.0.0.0:8080 et on stocke la DB dans /pb_data
CMD ["/app/pocketbase","serve","--http","0.0.0.0:8080","--dir","/pb_data"]

# Imagen base con Java 21
FROM openjdk:21-jdk-bookworm

# Instala zsh y utilidades básicas
RUN apt-get update && apt-get install -y \
    zsh curl git vim \
    && rm -rf /var/lib/apt/lists/*

# Establece el directorio de trabajo
WORKDIR /app

# (Opcional) Copia tu .zshrc personalizado si lo tienes localmente
# COPY .zshrc /root/.zshrc

# Cambia el shell por defecto a zsh
CMD ["zsh"]

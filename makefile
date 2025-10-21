SERVICE=java-dev
SRC_DIR=src

# 🧱 Construir la imagen
build:
	@echo "🛠️  Construyendo la imagen Docker..."
	docker compose -f docker-compose.yml build

# 💻 Entrar al contenedor (modo interactivo con zsh)
shell:
	@echo "🚀 Iniciando entorno de desarrollo..."
	docker compose -f docker-compose.yml run --rm $(SERVICE)

# 🧹 Limpiar contenedores e imágenes
clean:
	@echo "🧽 Limpiando recursos..."
	docker compose -f docker-compose.yml down --rmi all --volumes --remove-orphans

# 🏗️ Compilar un archivo Java dentro del contenedor
# Uso: make compile file=HelloWorld.java
compile:
	@echo "📦 Compilando $(file)..."
	docker compose -f docker-compose.yml run --rm $(SERVICE) javac $(SRC_DIR)/$(file)
	

# ▶️ Ejecutar un programa Java
# Uso: make run class=HelloWorld
run:
	@echo "🎯 Ejecutando $(class)..."
	docker compose -f docker-compose.yml run --rm $(SERVICE) java -cp $(SRC_DIR) $(class)

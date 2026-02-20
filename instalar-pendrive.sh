#!/bin/bash
# Script para montar pendrive e instalar o programa MinhaLojaDeGames no servidor Ubuntu
# Uso: sudo ./instalar-pendrive.sh [dispositivo]
# Exemplo: sudo ./instalar-pendrive.sh /dev/sda1
# Se não informar o dispositivo, o script tenta detectar automaticamente (sda1, sdb1, sdc1)

set -e

PONTO_MONTAGEM="/mnt/pendrive"
DESTINO_INSTALACAO="/opt/MinhaLojaDeGames"
DISPOSITIVO_ARG="$1"

echo "=========================================="
echo "  Instalação via Pendrive - MinhaLojaDeGames"
echo "=========================================="

# 1. Criar ponto de montagem
echo ""
echo "[1/5] Criando ponto de montagem..."
sudo mkdir -p "$PONTO_MONTAGEM"

# 2. Identificar o dispositivo do pendrive
echo ""
echo "[2/5] Identificando dispositivo do pendrive..."
echo ""
echo "Dispositivos disponíveis:"
lsblk -o NAME,SIZE,TYPE,MOUNTPOINT,MODEL

# Usar dispositivo informado ou detectar automaticamente
DISPOSITIVO=""
if [ -n "$DISPOSITIVO_ARG" ] && [ -b "$DISPOSITIVO_ARG" ]; then
    DISPOSITIVO="$DISPOSITIVO_ARG"
    echo "Usando dispositivo informado: $DISPOSITIVO"
else
    # O pendrive geralmente aparece como sda1, sdb1, etc. (não nvme, vda)
    # Prioridade: sda1 (comum quando NVMe é o disco principal), sdb1, sdc1
    for dev in /dev/sda1 /dev/sdb1 /dev/sdc1; do
        if [ -b "$dev" ]; then
            DISPOSITIVO="$dev"
            echo "Dispositivo detectado: $DISPOSITIVO"
            break
        fi
    done
fi

if [ -z "$DISPOSITIVO" ]; then
    echo ""
    echo "ERRO: Nenhum pendrive detectado!"
    echo "Verifique se o pendrive está conectado e execute: lsblk"
    echo ""
    echo "Se o pendrive for /dev/sda1, execute manualmente:"
    echo "  sudo mount /dev/sda1 $PONTO_MONTAGEM"
    exit 1
fi

# 3. Montar o pendrive
echo ""
echo "[3/5] Montando pendrive em $PONTO_MONTAGEM..."
# Desmontar se já estiver montado
sudo umount "$PONTO_MONTAGEM" 2>/dev/null || true
sudo mount "$DISPOSITIVO" "$PONTO_MONTAGEM"

echo "Pendrive montado com sucesso!"
echo ""
echo "Conteúdo do pendrive:"
ls -la "$PONTO_MONTAGEM"

# 4. Copiar/instalar o programa
echo ""
echo "[4/5] Instalando o programa..."

# Verificar se é projeto Maven (tem pom.xml)
if [ -f "$PONTO_MONTAGEM/pom.xml" ] || [ -f "$PONTO_MONTAGEM/MinhaLojaDeGames/pom.xml" ]; then
    echo "Projeto Maven/Spring Boot detectado!"
    if [ -f "$PONTO_MONTAGEM/MinhaLojaDeGames/pom.xml" ]; then
        ORIGEM="$PONTO_MONTAGEM/MinhaLojaDeGames"
    else
        ORIGEM="$PONTO_MONTAGEM"
    fi
    
    sudo mkdir -p "$DESTINO_INSTALACAO"
    sudo cp -r "$ORIGEM"/* "$DESTINO_INSTALACAO/"
    
    echo "Compilando o projeto..."
    cd "$DESTINO_INSTALACAO"
    if command -v mvn &> /dev/null; then
        sudo mvn clean package -DskipTests
        echo ""
        echo "Build concluído! JAR gerado em: $DESTINO_INSTALACAO/target/"
    else
        echo "Maven não encontrado. Instale com: sudo apt install maven"
        echo "Depois execute: cd $DESTINO_INSTALACAO && mvn clean package -DskipTests"
    fi
    
# Verificar se há JAR compilado
elif ls "$PONTO_MONTAGEM"/*.jar 1> /dev/null 2>&1; then
    echo "Arquivo JAR detectado!"
    sudo mkdir -p "$DESTINO_INSTALACAO"
    sudo cp "$PONTO_MONTAGEM"/*.jar "$DESTINO_INSTALACAO/"
    echo "JAR copiado para $DESTINO_INSTALACAO/"
    
else
    echo "Copiando todo o conteúdo para $DESTINO_INSTALACAO..."
    sudo mkdir -p "$DESTINO_INSTALACAO"
    sudo cp -r "$PONTO_MONTAGEM"/* "$DESTINO_INSTALACAO/" 2>/dev/null || true
fi

# 5. Desmontar o pendrive
echo ""
echo "[5/5] Desmontando pendrive..."
sudo umount "$PONTO_MONTAGEM"
echo "Pendrive desmontado com sucesso!"

echo ""
echo "=========================================="
echo "  Instalação concluída!"
echo "=========================================="
echo ""
echo "Para executar o MinhaLojaDeGames:"
echo "  cd $DESTINO_INSTALACAO"
echo "  java -jar target/MinhaLojaDeGames-*.jar"
echo ""
echo "Ou, se compilou localmente:"
echo "  cd $DESTINO_INSTALACAO && mvn spring-boot:run"
echo ""

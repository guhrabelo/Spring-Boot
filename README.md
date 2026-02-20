# MinhaLojaDeGames

Aplicação Spring Boot - Loja de Games.

## Instalação via Pendrive (Servidor Ubuntu)

### Problema comum: dispositivo incorreto

Se você tentou montar `/dev/sdb1` e recebeu o erro *"special device /dev/sdb1 does not exist"*, verifique o dispositivo correto com:

```bash
lsblk
```

Quando o disco principal é NVMe, o pendrive geralmente aparece como **`/dev/sda1`** (não sdb1).

### Opção 1: Script automático (recomendado)

1. Copie o projeto (incluindo este script) para o pendrive
2. Conecte o pendrive no servidor
3. Execute:

```bash
sudo ./instalar-pendrive.sh
```

Para especificar o dispositivo manualmente (ex: se for sda1):

```bash
sudo ./instalar-pendrive.sh /dev/sda1
```

### Opção 2: Montagem manual

```bash
# Criar ponto de montagem
sudo mkdir -p /mnt/pendrive

# Montar (use o dispositivo correto - geralmente sda1)
sudo mount /dev/sda1 /mnt/pendrive

# Ver conteúdo
ls /mnt/pendrive

# Copiar e compilar
sudo cp -r /mnt/pendrive/MinhaLojaDeGames /opt/
cd /opt/MinhaLojaDeGames
sudo mvn clean package -DskipTests

# Desmontar
sudo umount /mnt/pendrive
```

### Executar a aplicação

```bash
cd /opt/MinhaLojaDeGames
java -jar target/MinhaLojaDeGames-0.0.1-SNAPSHOT.jar
```

### Dependências

- Java 8+
- Maven (para compilar): `sudo apt install maven`
- MySQL (configure em `application.properties`)
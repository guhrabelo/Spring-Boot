# Spring-Boot

## Montar Pendrive no Ubuntu Server e Instalar Programa

### Problema Identificado

Ao tentar montar o pendrive com `sudo mount /dev/sdb1 /mnt/pendrive`, o erro ocorre porque o dispositivo correto é `/dev/sda1`, e não `/dev/sdb1`.

A saída do `lsblk` mostra:

```
NAME                      MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
sda                         8:0    1   7.2G  0 disk    ← PENDRIVE
└─sda1                      8:1    1   7.2G  0 part    ← PARTIÇÃO DO PENDRIVE
nvme0n1                   259:0    0 476.9G  0 disk
├─nvme0n1p1               259:1    0     1G  0 part /boot/efi
├─nvme0n1p2               259:2    0     2G  0 part /boot
└─nvme0n1p3               259:3    0 473.9G  0 part
  └─ubuntu--vg-ubuntu--lv 252:0    0   100G  0 lvm  /
```

### Comandos para Executar no Servidor

```bash
# 1. Montar o pendrive (usando o dispositivo correto: sda1)
sudo mount /dev/sda1 /mnt/pendrive

# 2. Verificar o conteúdo do pendrive
ls -la /mnt/pendrive/

# 3. Instalar o programa (depende do tipo de arquivo):

# Para arquivos .deb:
sudo dpkg -i /mnt/pendrive/nome-do-programa.deb
sudo apt install -f

# Para scripts .sh:
chmod +x /mnt/pendrive/nome-do-programa.sh
sudo /mnt/pendrive/nome-do-programa.sh

# Para arquivos .tar.gz:
sudo tar -xzf /mnt/pendrive/nome-do-programa.tar.gz -C /opt/

# 4. Desmontar o pendrive com segurança
sudo umount /mnt/pendrive
```

### Caso o mount falhe com erro de sistema de arquivos

Se o pendrive estiver formatado em NTFS:
```bash
sudo apt install ntfs-3g
sudo mount -t ntfs-3g /dev/sda1 /mnt/pendrive
```

Se o pendrive estiver formatado em exFAT:
```bash
sudo apt install exfat-fuse exfat-utils
sudo mount /dev/sda1 /mnt/pendrive
```

### Script Auxiliar

O arquivo `montar-pendrive-e-instalar.sh` contém um guia interativo com todos os passos detalhados.

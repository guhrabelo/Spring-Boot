#!/bin/bash
# =============================================================
# Script para montar pendrive e instalar programa no Ubuntu Server
# =============================================================
#
# PROBLEMA IDENTIFICADO:
#   Você tentou montar /dev/sdb1, mas o pendrive está em /dev/sda1.
#   No output do lsblk:
#     sda      8:0    1   7.2G  0 disk    <-- Este é o pendrive!
#     └─sda1   8:1    1   7.2G  0 part    <-- Esta é a partição do pendrive!
#
# SOLUÇÃO - Execute os comandos abaixo no seu servidor:
# =============================================================

set -e

echo "========================================"
echo " Montagem de Pendrive - Ubuntu Server"
echo "========================================"
echo ""

# --- PASSO 1: Identificar o dispositivo ---
echo "[PASSO 1] Listando dispositivos de bloco..."
echo ""
echo "Execute: lsblk"
echo ""
echo "Procure por um dispositivo com RM=1 (removível) e o tamanho do seu pendrive."
echo "No seu caso, o pendrive é /dev/sda (7.2G, RM=1)"
echo ""

# --- PASSO 2: Criar ponto de montagem (já feito) ---
echo "[PASSO 2] Criar ponto de montagem (se ainda não existir)..."
echo ""
echo "Execute: sudo mkdir -p /mnt/pendrive"
echo ""

# --- PASSO 3: Montar o pendrive ---
echo "[PASSO 3] Montar o pendrive..."
echo ""
echo "Execute: sudo mount /dev/sda1 /mnt/pendrive"
echo ""
echo "NOTA: Se o pendrive for formatado em NTFS, pode ser necessário instalar ntfs-3g:"
echo "  sudo apt install ntfs-3g"
echo ""
echo "Se for FAT32/exFAT:"
echo "  sudo apt install exfat-fuse exfat-utils"
echo ""

# --- PASSO 4: Listar conteúdo ---
echo "[PASSO 4] Listar o conteúdo do pendrive..."
echo ""
echo "Execute: ls -la /mnt/pendrive/"
echo ""

# --- PASSO 5: Instalar o programa ---
echo "[PASSO 5] Instalar o programa..."
echo ""
echo "Dependendo do tipo de arquivo no pendrive:"
echo ""
echo "  Se for um .deb:"
echo "    sudo dpkg -i /mnt/pendrive/nome-do-programa.deb"
echo "    sudo apt install -f   # corrige dependências se necessário"
echo ""
echo "  Se for um .sh (script de instalação):"
echo "    chmod +x /mnt/pendrive/nome-do-programa.sh"
echo "    sudo /mnt/pendrive/nome-do-programa.sh"
echo ""
echo "  Se for um .tar.gz:"
echo "    sudo tar -xzf /mnt/pendrive/nome-do-programa.tar.gz -C /opt/"
echo ""
echo "  Se for um .AppImage:"
echo "    cp /mnt/pendrive/nome-do-programa.AppImage /opt/"
echo "    chmod +x /opt/nome-do-programa.AppImage"
echo ""
echo "  Se for um .rpm (converter para .deb):"
echo "    sudo apt install alien"
echo "    sudo alien -d /mnt/pendrive/nome-do-programa.rpm"
echo "    sudo dpkg -i nome-do-programa.deb"
echo ""

# --- PASSO 6: Desmontar o pendrive ---
echo "[PASSO 6] Depois de instalar, desmonte o pendrive com segurança..."
echo ""
echo "Execute: sudo umount /mnt/pendrive"
echo ""

echo "========================================"
echo " RESUMO RÁPIDO - Copie e cole no servidor:"
echo "========================================"
echo ""
echo "  sudo mount /dev/sda1 /mnt/pendrive"
echo "  ls -la /mnt/pendrive/"
echo "  # Depois identifique o programa e instale conforme o tipo"
echo ""

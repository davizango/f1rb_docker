#!/bin/bash

echo "=========================================="
echo "Configuracao dos Repositorios Git - F1RB"
echo "=========================================="
echo ""

# Cores para output
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Verificar se o Git está disponível
if ! command -v git &> /dev/null; then
    echo -e "${RED}[ERRO] Git nao encontrado!${NC}"
    echo "Por favor, instale o Git."
    exit 1
fi

echo "[1/5] Configurando repositorio Docker (raiz)..."
git remote remove origin 2>/dev/null
git remote add origin git@github.com:davizango/f1rb_docker.git
echo -e "${GREEN}OK${NC} - Remote configurado: f1rb_docker"
git remote -v

echo ""
echo "[2/5] Commit das configuracoes Docker..."
git add .
git commit -m "Configuracao Docker - infraestrutura completa v2" 2>/dev/null || echo "Nada para commitar"
echo -e "${GREEN}OK${NC} - Commits realizados"

echo ""
echo "[3/5] Configurando public_html..."
cd public_html || exit 1

echo "Removendo conteudo atual..."
rm -rf .git * .[^.]* 2>/dev/null

echo "Clonando repositorio da aplicacao..."
if ! git clone git@github.com:davizango/f1rb.git .; then
    echo -e "${RED}[ERRO] Falha ao clonar o repositorio f1rb${NC}"
    exit 1
fi

echo -e "${GREEN}OK${NC} - Repositorio f1rb clonado"

echo ""
echo "[4/5] Verificando estrutura..."
git remote -v
ls -la
cd ..

echo ""
echo "[5/5] Configuracao concluida!"
echo ""
echo "=========================================="
echo "Resumo:"
echo "- Docker: git@github.com:davizango/f1rb_docker.git"
echo "- App:    git@github.com:davizango/f1rb.git"
echo "- .env:   Protegido (nao vai pro git)"
echo "=========================================="
echo ""
echo "Proximos passos:"
echo "1. Execute: docker-compose down"
echo "2. Execute: docker-compose up -d --build"
echo ""

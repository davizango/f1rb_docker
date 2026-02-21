# Configuração dos Repositórios Git

## Pré-requisitos
- Git instalado no Windows
- Acesso SSH configurado no GitHub
- Docker Desktop rodando

---

## Passo 1: Configurar o repositório Docker (raiz)

Abra o **Git Bash** ou **PowerShell** na pasta do projeto e execute:

```bash
# Na raiz do projeto (c:/Sites/darkhair-f1rb_v15_docker-695f5b38531c/darkhair-f1rb_v15_docker-695f5b38531c)

# 1. Remover remote atual (se existir)
git remote remove origin

# 2. Adicionar novo remote do Docker
git remote add origin git@github.com:davizango/f1rb_docker.git

# 3. Verificar
git remote -v

# 4. Commit das configurações atuais
git add .
git commit -m "Configuracao Docker - infraestrutura completa"

# 5. Enviar para o GitHub
git push -u origin main
```

---

## Passo 2: Configurar o .gitignore do Docker

O arquivo `.gitignore` na raiz já está configurado para ignorar:
- `public_html/` (aplicação tem git próprio)
- `.env` (dados sensíveis)
- `.idea/` (config IDE)

---

## Passo 3: Configurar o repositório da Aplicação (public_html)

```bash
# Entrar na pasta public_html
cd public_html

# 1. Remover tudo (CUIDADO: faça backup se tiver algo importante)
rm -rf *

# 2. Clonar o repositório da aplicação
git clone git@github.com:davizango/f1rb.git .

# 3. Verificar
git remote -v
ls -la
```

---

## Passo 4: Configurar o .env (dados sensíveis locais)

O arquivo `.env` já está no `.gitignore` e não será enviado para produção.

Se precisar recriar o `.env`:

```bash
# Na raiz do projeto
cat > .env << 'EOF'
# Configurações do PHP
PHP_VERSION=5.6

# Configurações do MySQL
MYSQL_VERSION=5.7
DB_ROOT_PASSWORD=rootpassword
DB_NAME=f1rb_database
DB_USERNAME=f1rb_user
DB_PASSWORD=f1rb_password

# Caminho do projeto
PROJECT_ROOT=./public_html
EOF
```

---

## Passo 5: Reiniciar o Docker

```bash
# Na raiz do projeto
docker-compose down
docker-compose up -d --build
```

---

## Estrutura Final

```
c:/Sites/darkhair-f1rb_v15_docker-695f5b38531c/
├── .git/                    # Repositório: f1rb_docker
├── .gitignore               # Ignora public_html/ e .env
├── docker-compose.yml
├── php/
├── apache/
├── mysql/
├── .env                     # Dados locais (não vai pro git)
└── public_html/             # Repositório: f1rb
    ├── .git/                # Repositório da aplicação
    ├── index.php
    ├── Calculos/
    └── ...
```

---

## Comandos úteis

### Atualizar apenas o Docker:
```bash
git add .
git commit -m "Atualizacao Docker"
git push
```

### Atualizar apenas a Aplicação:
```bash
cd public_html
git add .
git commit -m "Nova feature"
git push
cd ..
```

---

## Solução de problemas

### Se o Git não estiver no PATH do Windows:

1. Abra o **Git Bash** (vem com o Git for Windows)
2. Navegue até a pasta: `cd /c/Sites/darkhair-f1rb_v15_docker-695f5b38531c/darkhair-f1rb_v15_docker-695f5b38531c`
3. Execute os comandos acima

### Se der erro de permissão SSH:

```bash
# Testar conexão SSH
ssh -T git@github.com

# Se não funcionar, adicionar chave
ssh-add ~/.ssh/id_rsa

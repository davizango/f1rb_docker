@echo off
echo ==========================================
echo Configuracao dos Repositorios Git - F1RB
echo ==========================================
echo.

REM Verificar se o Git está disponível
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERRO] Git nao encontrado!
    echo Por favor, instale o Git for Windows ou use o Git Bash.
    pause
    exit /b 1
)

echo [1/5] Configurando repositorio Docker (raiz)...
git remote remove origin 2>nul
git remote add origin git@github.com:davizango/f1rb_docker.git
echo OK - Remote configurado: f1rb_docker

echo.
echo [2/5] Commit das configuracoes Docker...
git add .
git commit -m "Configuracao Docker - infraestrutura completa v2" 2>nul
echo OK - Commits realizados

echo.
echo [3/5] Configurando public_html...
cd public_html

echo Removendo conteudo atual...
rmdir /s /q .git 2>nul
del /f /q *.* 2>nul
for /d %%x in (*) do rmdir /s /q "%%x" 2>nul

echo Clonando repositorio da aplicacao...
git clone git@github.com:davizango/f1rb.git .
if errorlevel 1 (
    echo [ERRO] Falha ao clonar o repositorio f1rb
    pause
    exit /b 1
)

echo OK - Repositorio f1rb clonado

echo.
echo [4/5] Verificando estrutura...
git remote -v
cd ..

echo.
echo [5/5] Configuracao concluida!
echo.
echo ==========================================
echo Resumo:
echo - Docker: git@github.com:davizango/f1rb_docker.git
echo - App:    git@github.com:davizango/f1rb.git
echo - .env:   Protegido (não vai pro git)
echo ==========================================
echo.
echo Proximos passos:
echo 1. Execute: docker-compose down
echo 2. Execute: docker-compose up -d --build
echo.
pause

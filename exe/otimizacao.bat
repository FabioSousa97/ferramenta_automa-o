@echo off
title SCRIPT DE MANUTANÇÃO DO SISTEMA
color 0B


::verifica se o script esta rodando como administrador
net session > nul 2>&1
if %errorlevel% neq 0 (
	echo ERRO: ESTE SCRIPT PRECISA DE PERMISSAO DE ADMINISTRADOR !
	pause
	exit
)

:menu
cls
echo ===========================================================
echo 		menu de manutenção do windows
echo ==========================================================
echo	[1] Limpar Arquivos Temporarios (temp, %temp% e prefetch)
echo	[2] Limpar cache de Inicializacao e update
echo	[3] Executar Limpeza de Disco (cleanmgr)
echo	[4] Reparar Arquivos do Sitema (SFC E DISM)
echo	[5] Verifcar Erros no Disco (chkdsk)
echo	[6] Executar Todas as Manutencoes(completo)
echo	[7] sair
echo ==========================================================
set /p opcao= Escolha uma opcao (1-7)

if "%opcao%"=="1" goto limpar_temp
if "%opcao%"=="2" goto limpar_cache
if "%opcao%"=="3" goto limpeza_disco
if "%opcao%"=="4" goto reparar_sistema
if "%opcao%"=="5" goto verficar_disco
if "%opcao%"=="6" goto tudo
if "%opcao%"=="7" goto sair
echo opcao invalida! Tente novamente.
pause >nul
goto menu

:limpar_temp
cls
echo ==========================================================
echo LIMPANDO ARQUIVOS TEMPORARIOS....
echo ==========================================================
:: Apaga arquivos das pastas temporarias ignorando os que estao em uso
del /q /f /s "%USERPROFILE%\AppData\Local\Temp\*.*" 2>nul
del /q /f /s "C:\Windows\Temp\*.*" 2>nul
del /q /f /s "C:\Windows\Prefetch\*.*" 2>nul
for /d %%i in ("%USERPROFILE%\AppData\Local\Temp\*") do rmdir /s /q "%%i" 2>nul
for /d %%i in ("C:\Windows\Temp\*") do rmdir /s /q "%%i" 2>nul
for /d %%i in ("C:\Windows\Prefetch\*") do rmdir /s /q "%%i" 2>nul
echo.
echo Limpeza de temporarios concluida!
if "%tudo%"=="1" goto proximo2
pause
goto menu

:limpar_cache
cls
echo ======================================================
echo  LIMPANDO CACHE DE INICIALIZACAO E WINDOWS UPDATE
echo ======================================================
:: Para o servico de atualizacao para limpar o cache de downloads do Windows
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
echo Apagando cache do Windows Update...
del /f /q /s %windir%\SoftwareDistribution\Download\*.* >nul 2>&1
for /d %%i in (%windir%\SoftwareDistribution\Download\*) do rmdir /s /q "%%i" >nul 2>&1
net start wuauserv >nul 2>&1
net start bits >nul 2>&1
echo.
echo Limpeza de cache concluida!
if "%tudo%"=="1" goto proximo3
pause
goto menu

:limpeza_disco
cls
echo ======================================================
echo  EXECUTANDO LIMPEZA DE DISCO (CLEANMGR)
echo ======================================================
:: Abre a ferramenta nativa configurada para limpar arquivos desnecessarios
cleanmgr /sagerun:1
echo.
echo Processo de limpeza de disco iniciado!
if "%tudo%"=="1" goto proximo4
pause
goto menu

:reparar_sistema
cls
echo ======================================================
echo  REPARANDO ARQUIVOS DO SISTEMA (SFC E DISM)
echo ======================================================
echo 1/2 - Verificando a imagem do Windows (DISM)...
dism /online /cleanup-image /restorehealth
echo.
echo 2/2 - Corrigindo arquivos protegidos do sistema (SFC)...
sfc /scannow
echo.
echo Reparacao de arquivos concluida!
if "%tudo%"=="1" goto proximo5
pause
goto menu

:verificar_disco
cls
echo ======================================================
echo  VERIFICANDO ERROS NO DISCO (CHKDSK)
echo ======================================================
echo O comando CHKDSK verificara erros no disco na proxima inicializacao.
echo Deseja agendar a verificacao? (S/N)
set /p confirmar=
if /i "%confirmar%"=="S" (
    chkdsk C: /f /r
) else (
    echo Verificacao cancelada.
)
if "%tudo%"=="1" goto fim_tudo
pause
goto menu

:tudo
set tudo=1
goto limpar_temp
:proximo2
goto limpar_cache
:proximo3
goto limpeza_disco
:proximo4
goto reparar_sistema
:proximo5
goto verificar_disco
:fim_tudo
set tudo=0
echo ======================================================
echo  TODOS OS PROCEDIMENTOS CONCLUIDOS!
echo ======================================================
pause
goto menu

:sair
cls
echo Fechando o assistente de manutencao...
timeout /t 2 >nul
exit

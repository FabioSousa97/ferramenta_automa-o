@echo off
echo Limpando pastas temporárias...

:: Limpa a pasta TEMP do usuário atual
del /s /f /q "%temp%\*"
rd /s /q "%temp%"

:: Limpa a pasta TEMP do sistema
del /s /f /q "%windir%\temp\*"
rd /s /q "%windir%\temp"

:: Limpa a pasta Recent
del /s /f /q "%appdata%\Microsoft\Windows\Recent\*"
rd /s /q "%appdata%\Microsoft\Windows\Recent"

:: Limpa a pasta Prefetch
del /s /f /q "%windir%\Prefetch\*"
rd /s /q "%windir%\Prefetch"

:: Executa o SFC /scannow como administrador
echo Executando sfc /scannow...
powershell -Command "Start-Process cmd -ArgumentList '/c sfc /scannow' -Verb RunAs"

echo Limpeza concluída.
pause

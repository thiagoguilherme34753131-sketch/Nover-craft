@echo off
setlocal
cd /d "%~dp0"
where git >nul 2>nul || (echo ERRO: instale Git primeiro. & pause & exit /b 1)
if "%JAVA_HOME%"=="" (echo ERRO: configure JAVA_HOME com um JDK instalado. & pause & exit /b 1)
if not exist "Amethyst-Android\.git" (
  echo Baixando o motor Amethyst...
  git clone --recursive https://github.com/AngelAuraMC/Amethyst-Android.git
  if errorlevel 1 (echo Falha ao baixar o repositorio. & pause & exit /b 1)
) else (
  echo Atualizando o motor Amethyst...
  cd Amethyst-Android
  git pull --rebase
  git submodule update --init --recursive
  cd ..
)
python scripts\brand.py
if errorlevel 1 (echo Aviso: personalizacao automatica nao aplicada.)
cd Amethyst-Android
call gradlew.bat :app_pojavlauncher:assembleDebug
if errorlevel 1 (echo A compilacao falhou. Consulte as dependencias do README oficial. & pause & exit /b 1)
echo.
echo APK gerado em:
echo %CD%\app_pojavlauncher\build\outputs\apk\debug\
pause

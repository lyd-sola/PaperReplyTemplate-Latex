@echo off
setlocal

set "MAIN=PaperReplyTemplate"
if not "%~1"=="" set "MAIN=%~1"

if not exist "%MAIN%.tex" (
  echo Error: %MAIN%.tex not found. 1>&2
  echo Usage: scripts\build-xelatex.bat [main-file-without-extension] 1>&2
  exit /b 1
)

xelatex -synctex=1 -interaction=nonstopmode -halt-on-error "%MAIN%.tex"
if errorlevel 1 exit /b %errorlevel%

biber "%MAIN%"
if errorlevel 1 exit /b %errorlevel%

xelatex -synctex=1 -interaction=nonstopmode -halt-on-error "%MAIN%.tex"
if errorlevel 1 exit /b %errorlevel%

xelatex -synctex=1 -interaction=nonstopmode -halt-on-error "%MAIN%.tex"
if errorlevel 1 exit /b %errorlevel%

echo Built %MAIN%.pdf with XeLaTeX

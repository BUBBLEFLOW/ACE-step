@echo off
setlocal

REM bubbleflow Studio REST API launcher.
REM Sets writable runtime caches before starting the Python API server.

cd /d "%~dp0"

set "RUNTIME_CACHE=%~dp0runtime_cache"
set "ACESTEP_CACHE_ROOT=%RUNTIME_CACHE%\acestep"
set "ACESTEP_TMPDIR=%ACESTEP_CACHE_ROOT%\tmp"
set "TRITON_CACHE_DIR=%RUNTIME_CACHE%\triton"
set "TORCHINDUCTOR_CACHE_DIR=%RUNTIME_CACHE%\torch"
set "ACESTEP_LM_MODEL_PATH=acestep-5Hz-lm-0.6B"
set "ACESTEP_LM_BACKEND=pt"
set "ACESTEP_INIT_LLM=auto"

if not exist "%ACESTEP_CACHE_ROOT%" mkdir "%ACESTEP_CACHE_ROOT%"
if not exist "%ACESTEP_TMPDIR%" mkdir "%ACESTEP_TMPDIR%"
if not exist "%TRITON_CACHE_DIR%" mkdir "%TRITON_CACHE_DIR%"
if not exist "%TORCHINDUCTOR_CACHE_DIR%" mkdir "%TORCHINDUCTOR_CACHE_DIR%"

echo Starting bubbleflow Studio API...
echo API: http://127.0.0.1:8001
echo Studio HTML: %~dp0ui\studio.html
echo.
echo Keep this window open while using Studio.
echo.

"%~dp0python_embeded\python.exe" -u "%~dp0acestep\api_server.py" --host 127.0.0.1 --port 8001

echo.
echo bubbleflow Studio API stopped.
pause

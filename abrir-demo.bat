@echo off
REM Abre la app TaskBoard en vivo (Modulo 2). Requiere Node 18+.
cd /d "%~dp0"
start "" http://localhost:3220
node servidor.js

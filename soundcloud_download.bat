@echo off
chcp 65001 >nul
title SoundCloud Downloader
cd /d "%~dp0"

where yt-dlp >nul 2>&1
if errorlevel 1 (
    echo yt-dlp not found. Put yt-dlp.exe, ffmpeg.exe and ffprobe.exe next to this file.
    pause
    exit /b
)

if not exist "%~dp0Music" mkdir "%~dp0Music"

echo.
set /p "URL=Paste SoundCloud link (likes, profile or playlist): "
if "%URL%"=="" exit /b

yt-dlp --ffmpeg-location "%~dp0." -x --audio-format mp3 --audio-quality 0 --embed-thumbnail --add-metadata --ignore-errors --download-archive "%~dp0downloaded.txt" -o "%~dp0Music\%%(uploader)s - %%(title)s.%%(ext)s" "%URL%"

echo.
echo Done. Tracks are in the Music folder.
pause

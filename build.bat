@echo off
chcp 65001 >nul
rem Сборка CinDrivex.exe (нужен Rust: https://rustup.rs  — при установке выберите "x86_64-pc-windows-msvc"
rem и Visual Studio Build Tools с компонентом "Разработка классических приложений на C++")
where cargo >nul 2>nul
if errorlevel 1 (
  echo Не найден cargo. Установите Rust с https://rustup.rs и запустите этот файл снова.
  pause
  exit /b 1
)
cargo build --release
if errorlevel 1 (
  echo.
  echo Сборка не удалась. Пришлите текст ошибки выше.
  pause
  exit /b 1
)
if exist CinDrivex_portable rmdir /s /q CinDrivex_portable
mkdir CinDrivex_portable
copy /y target\release\CinDrivex.exe CinDrivex_portable\ >nul
echo.
echo Готово: папка CinDrivex_portable (CinDrivex.exe). Положите рядом ffprobe.exe и ffmpeg.exe при желании.
pause

@echo off
setlocal
chcp 65001 >nul
mode con: cols=90 lines=40
color 0E

:: ПРОВЕРКА ПРАВ
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] ОШИБКА: Нужно запустить от АДМИНИСТРАТОРА!
    pause & exit
)

:MENU
cls
echo.
echo           __         _________________________________________________
echo         /  \       /                                                 \
echo        (  o  )     ^|  Freedom-win11 Ultimate v2.0                     ^|
echo        /     \     ^|  "Qwak! Take control of your machine."           ^|
echo       /       \    \_________________________________________________/
echo      /_________\
echo.
echo [1] СОЗДАТЬ ТОЧКУ ВОССТАНОВЛЕНИЯ (Рекомендуется!)
echo.
echo --- ОПТИМИЗАЦИЯ СИСТЕМЫ ---
echo [2] Включить "Максимальную производительность" (Power Plan)
echo [3] Отключить гибернацию (Освободить место на диске)
echo [4] Очистить DNS-кеш (Ускорение сети)
echo.
echo --- UI И ИНТЕРФЕЙС ---
echo [5] Отключить поиск Bing в меню "Пуск"
echo [6] Отключить анимации окон (Ускорение отклика)
echo [7] Отключить Xbox Game Bar и запись
echo.
echo --- ОЧИСТКА ---
echo [8] Глубокая очистка Temp-папок
echo [0] Выход
echo ==========================================================================
set /p usercmd=Выбор: 

if "%usercmd%"=="1" goto TWEAK_RESTORE
if "%usercmd%"=="2" goto TWEAK_POWER
if "%usercmd%"=="3" goto TWEAK_HIBERNATE
if "%usercmd%"=="4" goto TWEAK_DNS
if "%usercmd%"=="5" goto TWEAK_SEARCH
if "%usercmd%"=="6" goto TWEAK_ANIM
if "%usercmd%"=="7" goto TWEAK_GAME
if "%usercmd%"=="8" goto TWEAK_CLEAN
if "%usercmd%"=="0" exit

goto MENU

:: --- ФУНКЦИИ ---

:TWEAK_RESTORE
echo [*] Создание точки восстановления...
wmic.exe /Namespace:\\root\default Path SystemRestore Call CreateRestorePoint "Freedom-v2-Backup", 100, 7 >nul
echo [OK] Готово! Теперь можно безопасно экспериментировать.
pause & goto MENU

:TWEAK_POWER
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
echo [OK] Схема "Максимальная производительность" добавлена. Выберите её в настройках питания!
pause & goto MENU

:TWEAK_HIBERNATE
powercfg -h off
echo [OK] Гибернация отключена (освобождено место равно объему ОЗУ).
pause & goto MENU

:TWEAK_DNS
ipconfig /flushdns
echo [OK] DNS-кеш очищен.
pause & goto MENU

:TWEAK_SEARCH
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableSearchBoxSuggestions /t REG_DWORD /d 1 /f
echo [OK] Поиск Bing в Пуске отключен.
pause & goto MENU

:TWEAK_ANIM
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v UserPreferencesMask /t REG_BINARY /d 9012038010000000 /f
echo [OK] Анимации ускорены. (Эффект проявится после перезагрузки)
pause & goto MENU

:TWEAK_GAME
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f
echo [OK] Game Bar отключен.
pause & goto MENU

:TWEAK_CLEAN
echo [*] Очистка мусора...
del /q /s /f %TEMP%\*
for /d %%x in (%TEMP%\*) do rd /s /q "%%x"
del /q /s /f C:\Windows\Temp\*
echo [OK] Система стала чище!
pause & goto MENU

@echo off
setlocal
if /i "%VSCMD_ARG_TGT_ARCH%"=="x64" set "game_dll=gamex86_64.dll"
if /i "%VSCMD_ARG_TGT_ARCH%"=="x86" set "game_dll=gamex86.dll"
if not defined game_dll (
    echo Run this from an x86 or x64 Visual Studio Developer Command Prompt.
    exit /b 1
)
if "%~4"=="" (
    echo Usage: %~nx0 curl-include-dir static-curl-lib static-zlib-lib output-dir
    exit /b 1
)
if not exist "%~f1\curl\curl.h" exit /b 1
if not exist "%~f2" exit /b 1
if not exist "%~f3" exit /b 1
if not exist "%~f4" mkdir "%~f4" || exit /b 1
pushd "%~f4" || exit /b 1
cl /nologo /LD /O2 /TC /DC_ONLY /DWIN32 /DCURL_STATICLIB /D_CRT_SECURE_NO_WARNINGS /I"%~f1" "%~dp0*.c" /Fe:%game_dll% /link /DEF:"%~dp0ctf.def" "%~f2" "%~f3" ws2_32.lib crypt32.lib secur32.lib bcrypt.lib iphlpapi.lib normaliz.lib wldap32.lib advapi32.lib winmm.lib
set "build_status=%errorlevel%"
popd
exit /b %build_status%

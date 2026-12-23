@echo off
setlocal enableextensions

rem Usage: build.bat [debug|release]   (default: release)
rem Expects to be run from a terminal where vsvarsall.bat was already called.

set "CONFIG=release"
if /i "%~1"=="debug" set "CONFIG=debug"
if not "%~1"=="" if /i not "%~1"=="debug" if /i not "%~1"=="release" (
    echo Usage: %~nx0 [debug^|release]
    exit /b 1
)

set "ROOT=%~dp0"
set "OUT=%ROOT%build\%CONFIG%"
set "SRC=%ROOT%src\ms_delta.cpp"

rem Create build\<config> (and build\ if missing)
if not exist "%OUT%\" mkdir "%OUT%"
if not exist "%OUT%\" (
    echo Failed to create output directory %OUT%
    exit /b 1
)

set "CL_FLAGS=/nologo /TP /EHsc /std:c++latest /WX /DUNICODE /D_UNICODE /D_WINDOWS /DWIN32 /FS"

if /i "%CONFIG%"=="debug" (
    set "CL_FLAGS=%CL_FLAGS% /Ob0 /Od /RTC1 /MTd /Zi /Fd%OUT%\\"
    set "LINK_FLAGS=/DEBUG /INCREMENTAL"
) else (
    rem Release: optimized, no debug info, no PDB
    set "CL_FLAGS=%CL_FLAGS% /O2 /Ob2 /DNDEBUG /MT"
    set "LINK_FLAGS=/DEBUG:NONE /INCREMENTAL:NO"
)

echo Building %CONFIG% into %OUT%
cl.exe %CL_FLAGS% "/Fo%OUT%\\" "/Fe%OUT%\ms_delta.exe" "%SRC%" /link /MACHINE:X64 /SUBSYSTEM:CONSOLE %LINK_FLAGS% msdelta.lib
exit /b %ERRORLEVEL%

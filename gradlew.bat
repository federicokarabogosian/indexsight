@'
@echo off
setlocal

set DIRNAME=%~dp0
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%

rem Resolve any symbolic links
for %%I in ("%APP_HOME%") do set APP_HOME=%%~fI

set GRADLE_HOME=%APP_HOME%

if not "%JAVA_HOME%" == "" goto execute

echo.
echo ERROR: JAVA_HOME no está configurado.
echo.
echo No se pudo encontrar la variable de entorno JAVA_HOME.
echo Por favor, configura JAVA_HOME para que apunte a la instalación de JDK.
echo.
exit /b 1

:execute
if exist "%JAVA_HOME%\bin\java.exe" (
    set JAVA_EXE="%JAVA_HOME%\bin\java.exe"
) else (
    set JAVA_EXE=java
)

%JAVA_EXE% -classpath "%GRADLE_HOME%\gradle\wrapper\gradle-wrapper.jar" org.gradle.wrapper.GradleWrapperMain %*
if ERRORLEVEL 1 exit /b %ERRORLEVEL%
endlocal
'@ | Out-File -FilePath .\gradlew.bat -Encoding ascii -Force
@echo off
echo ========================================
echo   SuperBizAgent Startup
echo ========================================
echo.

REM Set Java 17
set JAVA_HOME=C:\Program Files\Java\java17
set PATH=D:\maven\apache-maven-3.9.4\bin;%JAVA_HOME%\bin;%PATH%

REM Set API Key
set DASHSCOPE_API_KEY=sk-11d5b6995f994187bb779c33f37962fb

echo [INFO] Java version:
java -version
echo.

echo [INFO] Compiling application...
D:\maven\apache-maven-3.9.4\bin\mvn.cmd clean compile -DskipTests
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Compilation failed!
    pause
    exit /b 1
)

echo.
echo [INFO] Starting Spring Boot application...
echo [INFO] Please wait for "Started Main" message
echo.

D:\maven\apache-maven-3.9.4\bin\mvn.cmd spring-boot:run -DskipTests

pause

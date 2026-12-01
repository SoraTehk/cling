@echo off
"C:/Coding/Python314/python3.exe" "%~dp0llvm-lit.py" %*
exit /b %errorlevel%

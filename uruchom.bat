@echo off
rem Uruchamia gotowa aplikacje (wymaga 64-bitowej Javy 11 lub nowszej)
cd /d "%~dp0Candy"
java -Djava.library.path=..\CLIPSJNI\lib -jar CandyDemo.jar
if errorlevel 1 pause

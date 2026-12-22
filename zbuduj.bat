@echo off
rem Kompiluje zrodla, tworzy Candy\CandyDemo.jar oraz exe\CandyDemo\CandyDemo.exe (wymaga JDK 17 lub nowszego)
cd /d "%~dp0Candy"
javac --release 11 -encoding UTF-8 -cp ..\CLIPSJNI\lib\CLIPSJNI.jar -d bin src\CandyDemo.java || exit /b 1
jar cfm CandyDemo.jar manifest.txt -C bin . -C src resources -C src images || exit /b 1

cd ..
if exist exe\CandyDemo rmdir /s /q exe\CandyDemo
if exist exe\wsad rmdir /s /q exe\wsad
mkdir exe\wsad
copy /y Candy\CandyDemo.jar exe\wsad >nul
copy /y Candy\candydemo.clp exe\wsad >nul
copy /y CLIPSJNI\lib\CLIPSJNI.jar exe\wsad >nul
copy /y CLIPSJNI\lib\CLIPSJNI.dll exe\wsad >nul
jpackage --type app-image --name CandyDemo --input exe\wsad --main-jar CandyDemo.jar --main-class CandyDemo --add-modules java.desktop --java-options "-Djava.library.path=$APPDIR" --java-options "-Dcandy.rules=$APPDIR\candydemo.clp" --java-options "--enable-native-access=ALL-UNNAMED" --dest exe || exit /b 1
rmdir /s /q exe\wsad
echo Gotowe: Candy\CandyDemo.jar oraz exe\CandyDemo\CandyDemo.exe

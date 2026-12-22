# What should I eat? Candy Edition

System ekspertowy, który na podstawie odpowiedzi użytkownika dobiera słodycze.
Baza wiedzy powstała na podstawie schematu "What should I eat? Candy Edition".
![Diagram](what-should-i-eat-candy-version.jpg)

## Autorzy

- Adrian Ciesielski 164171
- Maksymilian Urbanowicz 164139

## Wersje

| Składnik | Wersja |
|---|---|
| JDK | 11 lub nowszy, 64-bit (kompilacja z `--release 11`, sprawdzone na Temurin 25) |
| CLIPSJNI | 0.3 (64-bit, dołączone w `CLIPSJNI/lib`) |
| System | Windows 64-bit |

## Uruchomienie

- Gotowa aplikacja (`Candy/CandyDemo.jar`): `uruchom.bat`, wymaga 64-bitowej Javy 11 lub nowszej
- Kompilacja ze źródeł: `zbuduj.bat` (JDK 17 lub nowszy, bo używa `jpackage`); tworzy też `exe/CandyDemo/CandyDemo.exe`, który działa bez instalowania Javy
- Eclipse: File -> Import -> General -> Existing Projects into Workspace, wskazać ten folder,
  a potem uruchomić `Candy Demo.launch`
- IntelliJ IDEA: otworzyć ten folder, ustawić SDK 11 lub nowszy i uruchomić konfigurację `CandyDemo`

## Budowa

| Element | Plik |
|---|---|
| Baza wiedzy (reguły CLIPS) | `Candy/candydemo.clp` |
| Interfejs (Java Swing) | `Candy/src/CandyDemo.java` |
| Teksty pytań i nazwy słodyczy | `Candy/src/resources/CandyResources.properties` |
| Grafiki | `Candy/src/images/` |

# SchoolApp

Labb 4 i kursen Databaser (bygger vidare på labb 3). En konsolapp i C# som använder Entity Framework Core mot databasen SchoolDB.

## Funktioner

1. Visa alla studenter, sorterade på för- eller efternamn
2. Visa studenter i en klass
3. Lägg till student
4. Visa all personal eller en befattning
5. Lägg till personal
6. Antal lärare per avdelning
7. Klass, kurser och betyg för alla studenter
8. Aktiva kurser
9. Sätt betyg

De fyra SQL-frågorna ligger sist i `Labb4_SchoolDB.sql`.

## Köra programmet

1. Kör `Labb4_SchoolDB.sql` i SSMS (eller VS Code på Mac). Den skapar databasen med exempeldata.
2. Kör `dotnet run` i den här mappen.

Programmet ansluter till `localhost` med Windows-inloggning. Med Docker på Mac anger man sin egen anslutning först:

```
export SCHOOLDB_CONNECTION='Server=localhost;Database=SchoolDB;User Id=sa;Password=DITT_LÖSENORD;TrustServerCertificate=True'
```

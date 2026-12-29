# SchoolApp

Labb 3 i kursen Databaser. En konsolapp i C# som använder Entity Framework Core mot databasen SchoolDB.

## Funktioner

1. Visa alla studenter, sorterade på för- eller efternamn
2. Visa studenter i en klass
3. Lägg till student
4. Visa all personal eller en befattning
5. Lägg till personal

SQL-frågorna (antal studenter per klass och snittbetyg per kurs) ligger sist i `Labb3_SchoolDB.sql`.

## Köra programmet

1. Kör `Labb3_SchoolDB.sql` i SSMS (eller VS Code på Mac). Den skapar databasen med exempeldata.
2. Kör `dotnet run` i den här mappen.

Programmet ansluter till `localhost` med Windows-inloggning. Med Docker på Mac anger man sin egen anslutning först:

```
export SCHOOLDB_CONNECTION='Server=localhost;Database=SchoolDB;User Id=sa;Password=DITT_LÖSENORD;TrustServerCertificate=True'
```

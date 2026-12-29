using Microsoft.Data.SqlClient;

namespace SchoolApp;

public class Program
{
    public static void Main()
    {
        Console.OutputEncoding = System.Text.Encoding.UTF8;

        while (true)
        {
            Console.WriteLine();
            Console.WriteLine("=== SchoolApp ===");
            Console.WriteLine("[1] Visa alla studenter");
            Console.WriteLine("[2] Visa studenter i en klass");
            Console.WriteLine("[3] Lägg till student");
            Console.WriteLine("[4] Visa personal");
            Console.WriteLine("[5] Lägg till personal");
            Console.WriteLine("[0] Avsluta");

            int choice = Input.AskNumber("Val: ", [0, 1, 2, 3, 4, 5]);
            if (choice == 0)
                return;

            try
            {
                switch (choice)
                {
                    case 1: StudentMenu.ShowAll(); break;
                    case 2: StudentMenu.ShowByClass(); break;
                    case 3: StudentMenu.Add(); break;
                    case 4: StaffMenu.Show(); break;
                    case 5: StaffMenu.Add(); break;
                }
            }
            catch (SqlException ex)
            {
                Console.WriteLine("Kunde inte nå databasen: " + ex.Message);
            }
        }
    }
}

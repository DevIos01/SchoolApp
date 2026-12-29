using Microsoft.EntityFrameworkCore;
using SchoolApp.Data;

namespace SchoolApp;

// Helpers for reading from the user, so the same loops are not repeated everywhere
public static class Input
{
    public static string Ask(string question)
    {
        while (true)
        {
            Console.Write(question);
            string? answer = Console.ReadLine();

            if (!string.IsNullOrWhiteSpace(answer))
                return answer.Trim();

            Console.WriteLine("Får inte vara tomt.");
        }
    }

    // Asks until the answer is one of the allowed numbers
    public static int AskNumber(string question, List<int> allowed)
    {
        while (true)
        {
            if (int.TryParse(Ask(question), out int number) && allowed.Contains(number))
                return number;

            Console.WriteLine("Välj ett av numren i listan.");
        }
    }

    public static int AskSalary()
    {
        while (true)
        {
            if (int.TryParse(Ask("Månadslön i kronor: "), out int salary) && salary > 0)
                return salary;

            Console.WriteLine("Skriv ett heltal, till exempel 35000.");
        }
    }

    // Email is optional, so an empty answer is saved as NULL
    public static string? AskEmail()
    {
        Console.Write("E-post (Enter för att hoppa över): ");
        string? answer = Console.ReadLine();
        return string.IsNullOrWhiteSpace(answer) ? null : answer.Trim();
    }

    // Saves and tells the user if the database says no
    public static void Save(SchoolContext db, string successMessage)
    {
        try
        {
            db.SaveChanges();
            Console.WriteLine(successMessage);
        }
        catch (DbUpdateException ex)
        {
            Console.WriteLine("Det gick inte att spara: " + ex.InnerException?.Message);
        }
    }
}

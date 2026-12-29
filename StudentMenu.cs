using System.Text.RegularExpressions;
using Microsoft.EntityFrameworkCore;
using SchoolApp.Data;
using SchoolApp.Models;

namespace SchoolApp;

public static class StudentMenu
{
    public static void ShowAll()
    {
        using var db = new SchoolContext();
        Print(Sort(db.Students.Include(s => s.Class)));
    }

    public static void ShowByClass()
    {
        using var db = new SchoolContext();
        int classId = ChooseClass(db);
        Print(Sort(db.Students.Include(s => s.Class).Where(s => s.ClassId == classId)));
    }

    // Class, courses and grades for every student
    public static void ShowInfo()
    {
        using var db = new SchoolContext();

        var students = db.Students
            .Include(s => s.Class)
            .Include(s => s.Enrollments).ThenInclude(e => e.Course)
            .Include(s => s.Enrollments).ThenInclude(e => e.StudentGrade!.Grade)
            .OrderBy(s => s.LastName);

        foreach (var s in students)
        {
            Console.WriteLine($"\n{s.FirstName} {s.LastName}, {s.Class.Name}");

            if (s.Enrollments.Count == 0)
                Console.WriteLine("  Inga kurser");

            foreach (var e in s.Enrollments)
            {
                string status = e.IsFinished ? "avslutad" : "pågående";
                string grade = e.StudentGrade == null ? "-" : e.StudentGrade.Grade.Letter;
                Console.WriteLine($"  {e.Course.Name,-15} {status,-10} betyg: {grade}");
            }
        }
    }

    public static void Add()
    {
        using var db = new SchoolContext();

        var student = new Student
        {
            FirstName = Input.Ask("Förnamn: "),
            LastName = Input.Ask("Efternamn: "),
            PersonalNumber = AskPersonalNumber(),
            Email = Input.AskEmail(),
            ClassId = ChooseClass(db)
        };

        db.Students.Add(student);
        Input.Save(db, $"{student.FirstName} {student.LastName} är sparad.");
    }

    private static IQueryable<Student> Sort(IQueryable<Student> students)
    {
        int column = Input.AskNumber("Sortera på [1] Förnamn [2] Efternamn: ", [1, 2]);
        int order = Input.AskNumber("Ordning [1] Stigande [2] Fallande: ", [1, 2]);

        if (column == 1 && order == 1)
            return students.OrderBy(s => s.FirstName);
        if (column == 1)
            return students.OrderByDescending(s => s.FirstName);
        if (order == 1)
            return students.OrderBy(s => s.LastName);

        return students.OrderByDescending(s => s.LastName);
    }

    // Shows all classes and returns the id of the one the user picks
    private static int ChooseClass(SchoolContext db)
    {
        var classes = db.Classes.OrderBy(c => c.Name).ToList();

        Console.WriteLine("\nKlasser:");
        foreach (var c in classes)
            Console.WriteLine($"  [{c.ClassId}] {c.Name}");

        return Input.AskNumber("Välj klass: ", classes.Select(c => c.ClassId).ToList());
    }

    private static string AskPersonalNumber()
    {
        while (true)
        {
            string answer = Input.Ask("Personnummer (ÅÅÅÅMMDD-XXXX): ");

            if (Regex.IsMatch(answer, "^[0-9]{8}-[0-9]{4}$"))
                return answer;

            Console.WriteLine("Fel format, skriv till exempel 20080312-1234.");
        }
    }

    private static void Print(IQueryable<Student> students)
    {
        Console.WriteLine();
        foreach (var s in students)
            Console.WriteLine($"{s.FirstName + " " + s.LastName,-25} {s.PersonalNumber,-15} {s.Class.Name}");
    }
}

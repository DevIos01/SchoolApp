using Microsoft.EntityFrameworkCore;
using SchoolApp.Data;
using SchoolApp.Models;

namespace SchoolApp;

public static class CourseMenu
{
    public static void ShowActive()
    {
        using var db = new SchoolContext();

        Console.WriteLine("\nAktiva kurser:");
        foreach (var c in db.Courses.Where(c => c.IsActive).OrderBy(c => c.Name))
            Console.WriteLine($"{c.Name,-20} {c.CourseCode,-12} {c.Points} poäng");
    }

    public static void SetGrade()
    {
        using var db = new SchoolContext();

        // only ongoing courses that do not have a grade yet
        var enrollments = db.Enrollments
            .Include(e => e.Student)
            .Include(e => e.Course)
            .Where(e => !e.IsFinished && e.StudentGrade == null)
            .OrderBy(e => e.Student.LastName)
            .ToList();

        if (enrollments.Count == 0)
        {
            Console.WriteLine("Det finns inga studenter som väntar på betyg.");
            return;
        }

        Console.WriteLine("\nStudenter utan betyg:");
        foreach (var e in enrollments)
            Console.WriteLine($"  [{e.EnrollmentId}] {e.Student.FirstName} {e.Student.LastName} - {e.Course.Name}");
        int enrollmentId = Input.AskNumber("Välj student och kurs: ", enrollments.Select(e => e.EnrollmentId).ToList());

        var teachers = db.Staff.Where(s => s.Role.Name == "Lärare").OrderBy(s => s.LastName).ToList();
        Console.WriteLine("\nLärare:");
        foreach (var t in teachers)
            Console.WriteLine($"  [{t.StaffId}] {t.FirstName} {t.LastName}");
        int teacherId = Input.AskNumber("Vem sätter betyget: ", teachers.Select(t => t.StaffId).ToList());

        var grades = db.Grades.OrderBy(g => g.Letter).ToList();
        Console.WriteLine("\nBetyg:");
        foreach (var g in grades)
            Console.WriteLine($"  [{g.GradeId}] {g.Letter}");
        int gradeId = Input.AskNumber("Välj betyg: ", grades.Select(g => g.GradeId).ToList());

        try
        {
            db.StudentGrades.Add(new StudentGrade
            {
                EnrollmentId = enrollmentId,
                TeacherId = teacherId,
                GradeId = gradeId,
                GradeDate = DateOnly.FromDateTime(DateTime.Today)
            });

            // the course is finished when the grade is set
            enrollments.First(e => e.EnrollmentId == enrollmentId).IsFinished = true;

            db.SaveChanges();
            Console.WriteLine("Betyget är sparat.");
        }
        catch (Exception ex)
        {
            Console.WriteLine("Något gick fel, betyget sparades inte: " + (ex.InnerException?.Message ?? ex.Message));
        }
    }
}

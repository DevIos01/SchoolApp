namespace SchoolApp.Models;

public class Student
{
    public int StudentId { get; set; }
    public string FirstName { get; set; } = "";
    public string LastName { get; set; } = "";
    public string PersonalNumber { get; set; } = "";
    public string? Email { get; set; }

    // foreign key + the class it points to
    public int ClassId { get; set; }
    public SchoolClass Class { get; set; } = null!;

    public List<Enrollment> Enrollments { get; set; } = [];
}

namespace SchoolApp.Models;

public class StudentGrade
{
    public int StudentGradeId { get; set; }

    public int EnrollmentId { get; set; }
    public Enrollment Enrollment { get; set; } = null!;

    public int TeacherId { get; set; }
    public Staff Teacher { get; set; } = null!;

    public int GradeId { get; set; }
    public Grade Grade { get; set; } = null!;

    public DateOnly GradeDate { get; set; }
}

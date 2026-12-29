namespace SchoolApp.Models;

// A student registered on a course
public class Enrollment
{
    public int EnrollmentId { get; set; }

    public int StudentId { get; set; }
    public Student Student { get; set; } = null!;

    public int CourseId { get; set; }
    public Course Course { get; set; } = null!;

    // false = ongoing, true = finished
    public bool IsFinished { get; set; }

    // null until the student has a grade
    public StudentGrade? StudentGrade { get; set; }
}

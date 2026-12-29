using Microsoft.EntityFrameworkCore;
using SchoolApp.Models;

namespace SchoolApp.Data;

// The link between the C# classes and the tables in SchoolDB
public class SchoolContext : DbContext
{
    public DbSet<Student> Students { get; set; }
    public DbSet<SchoolClass> Classes { get; set; }
    public DbSet<Staff> Staff { get; set; }
    public DbSet<Role> Roles { get; set; }
    public DbSet<Department> Departments { get; set; }
    public DbSet<Course> Courses { get; set; }
    public DbSet<Enrollment> Enrollments { get; set; }
    public DbSet<Grade> Grades { get; set; }
    public DbSet<StudentGrade> StudentGrades { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder options)
    {
        // On a Mac (Docker) the login is read from SCHOOLDB_CONNECTION,
        // so the password never ends up on GitHub.
        string connection = Environment.GetEnvironmentVariable("SCHOOLDB_CONNECTION")
            ?? "Server=localhost;Database=SchoolDB;Trusted_Connection=True;TrustServerCertificate=True";

        options.UseSqlServer(connection);
    }
}

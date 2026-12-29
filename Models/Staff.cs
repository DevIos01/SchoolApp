using Microsoft.EntityFrameworkCore;

namespace SchoolApp.Models;

public class Staff
{
    public int StaffId { get; set; }
    public string FirstName { get; set; } = "";
    public string LastName { get; set; } = "";
    public string? Email { get; set; }
    public DateOnly HireDate { get; set; }

    // same as DECIMAL(10,2) in the database
    [Precision(10, 2)]
    public decimal MonthlySalary { get; set; }

    // foreign key + the role it points to
    public int RoleId { get; set; }
    public Role Role { get; set; } = null!;

    public int DepartmentId { get; set; }
    public Department Department { get; set; } = null!;
}

namespace SchoolApp.Models;

public class Staff
{
    public int StaffId { get; set; }
    public string FirstName { get; set; } = "";
    public string LastName { get; set; } = "";
    public string? Email { get; set; }
    public DateOnly HireDate { get; set; }

    // foreign key + the role it points to
    public int RoleId { get; set; }
    public Role Role { get; set; } = null!;
}

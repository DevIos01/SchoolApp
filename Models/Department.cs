namespace SchoolApp.Models;

public class Department
{
    public int DepartmentId { get; set; }
    public string Name { get; set; } = "";

    public List<Staff> Staff { get; set; } = [];
}

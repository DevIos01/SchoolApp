using Microsoft.EntityFrameworkCore;
using SchoolApp.Data;
using SchoolApp.Models;

namespace SchoolApp;

public static class StaffMenu
{
    public static void Show()
    {
        using var db = new SchoolContext();
        int roleId = ChooseRole(db, showAll: true);

        IQueryable<Staff> staff = db.Staff.Include(s => s.Role).Include(s => s.Department);

        // 0 = all staff, otherwise only the chosen role
        if (roleId != 0)
            staff = staff.Where(s => s.RoleId == roleId);

        Console.WriteLine();
        foreach (var s in staff.OrderBy(s => s.LastName))
            Console.WriteLine($"{s.FirstName + " " + s.LastName,-25} {s.Role.Name,-15} {s.Department.Name,-20} anställd {s.HireDate:yyyy-MM-dd}");
    }

    public static void Add()
    {
        using var db = new SchoolContext();

        var person = new Staff
        {
            FirstName = Input.Ask("Förnamn: "),
            LastName = Input.Ask("Efternamn: "),
            Email = Input.AskEmail(),
            HireDate = DateOnly.FromDateTime(DateTime.Today),
            MonthlySalary = Input.AskSalary(),
            RoleId = ChooseRole(db, showAll: false),
            DepartmentId = ChooseDepartment(db)
        };

        db.Staff.Add(person);
        Input.Save(db, $"{person.FirstName} {person.LastName} är sparad.");
    }

    public static void TeachersPerDepartment()
    {
        using var db = new SchoolContext();

        var departments = db.Departments
            .OrderBy(d => d.Name)
            .Select(d => new { d.Name, Teachers = d.Staff.Count(s => s.Role.Name == "Lärare") });

        Console.WriteLine("\nAntal lärare per avdelning:");
        foreach (var d in departments)
            Console.WriteLine($"{d.Name,-20} {d.Teachers}");
    }

    private static int ChooseDepartment(SchoolContext db)
    {
        var departments = db.Departments.OrderBy(d => d.DepartmentId).ToList();

        Console.WriteLine("\nAvdelningar:");
        foreach (var d in departments)
            Console.WriteLine($"  [{d.DepartmentId}] {d.Name}");

        return Input.AskNumber("Välj avdelning: ", departments.Select(d => d.DepartmentId).ToList());
    }

    private static int ChooseRole(SchoolContext db, bool showAll)
    {
        var roles = db.Roles.OrderBy(r => r.RoleId).ToList();
        var allowed = roles.Select(r => r.RoleId).ToList();

        Console.WriteLine("\nBefattningar:");
        if (showAll)
        {
            Console.WriteLine("  [0] Alla");
            allowed.Add(0);
        }
        foreach (var r in roles)
            Console.WriteLine($"  [{r.RoleId}] {r.Name}");

        return Input.AskNumber("Välj befattning: ", allowed);
    }
}

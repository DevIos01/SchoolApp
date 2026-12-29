using System.ComponentModel.DataAnnotations;

namespace SchoolApp.Models;

// called SchoolClass because "class" is a reserved word in C#
public class SchoolClass
{
    [Key]
    public int ClassId { get; set; }
    public string Name { get; set; } = "";
    public int StartYear { get; set; }

    public int TeacherId { get; set; }
    public Staff Teacher { get; set; } = null!;
}

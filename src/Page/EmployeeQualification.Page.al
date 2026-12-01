page 69120 "Employee Qualification"
{
    SourceTable = "Employee Qualification";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                }
                field("Qualification Code"; "Qualification Code")
                {
                }
                field(Description; Description)
                {
                }
                field("From Date"; "From Date")
                {
                }
                field("To Date"; "To Date")
                {
                }
                field("Institution/Company"; "Institution/Company")
                {
                }
                field(Cost; Cost)
                {
                }
                field("Course Grade"; "Course Grade")
                {
                }
                field(Comment; Comment)
                {
                }
                field("Expiration Date"; "Expiration Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000013; Notes)
            {
            }
            systempart(Control1000000014; MyNotes)
            {
            }
            systempart(Control1000000015; Links)
            {
            }
        }
    }
}

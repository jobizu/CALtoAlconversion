page 69135 Dependants
{
    SourceTable = "Employee Beneficiaries";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(SurName; SurName)
                {
                }
                field("Other Names"; "Other Names")
                {
                }
                field(Relationship; Relationship)
                {
                }
                field("Office Tel No"; "Office Tel No")
                {
                }
                field(Address; Address)
                {
                }
                field("Home Tel No"; "Home Tel No")
                {
                }
                field(Remarks; Remarks)
                {
                }
                field("ID No/Passport No"; "ID No/Passport No")
                {
                }
                field("Date Of Birth"; "Date Of Birth")
                {
                }
                field(Occupation; Occupation)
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

page 69048 "Salary Scale"
{
    SourceTable = "Salary Mapping";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Rank; Rank)
                {
                }
                field("Profit Centre"; "Profit Centre")
                {
                }
                field("Basic Salary"; "Basic Salary")
                {
                }
                field("House Allowance"; "House Allowance")
                {
                }
                field("Uniform Cleaning Allowance"; "Uniform Cleaning Allowance")
                {
                }
                field("Responsibility Allowance"; "Responsibility Allowance")
                {
                }
                field("Meal Allowance"; "Meal Allowance")
                {
                }
                field("Night Allowance"; "Night Allowance")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000011; Notes)
            {
            }
            systempart(Control1000000012; MyNotes)
            {
            }
            systempart(Control1000000013; Links)
            {
            }
        }
    }
}

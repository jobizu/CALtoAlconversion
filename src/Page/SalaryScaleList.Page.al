page 69022 "Salary Scale List"
{
    SourceTable = "Salary Scales";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Scale; Scale)
                {
                }
                field(Description; Description)
                {
                }
                field("Minimum Pointer"; "Minimum Pointer")
                {
                }
                field("Maximum Pointer"; "Maximum Pointer")
                {
                }
                field("Responsibility Allowance"; "Responsibility Allowance")
                {
                }
                field("Commuter Allowance"; "Commuter Allowance")
                {
                }
                field("In Patient Limit"; "In Patient Limit")
                {
                }
                field("Out Patient Limit"; "Out Patient Limit")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000010; Outlook)
            {
            }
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

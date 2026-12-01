page 75127 "IFS Insurance Requirement"
{
    SourceTable = "IFS Insurance Requirement";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("IFS Code"; "IFS Code")
                {
                }
                field("Insurance Type"; "Insurance Type")
                {
                }
                field("Policy Cover Type"; "Policy Cover Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Minimum Policy Coverage (LCY)"; "Minimum Policy Coverage (LCY)")
                {
                }
            }
        }
    }
}

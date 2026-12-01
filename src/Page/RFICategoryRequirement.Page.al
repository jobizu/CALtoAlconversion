page 75043 "RFI Category Requirement"
{
    SourceTable = "RFI Category Requirement";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Category ID"; "Category ID")
                {
                }
                field("Requirement Code"; "Requirement Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Requirement Type"; "Requirement Type")
                {
                }
            }
        }
    }
}

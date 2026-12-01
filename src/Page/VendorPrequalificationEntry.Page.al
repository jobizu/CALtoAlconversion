page 75084 "Vendor Prequalification Entry"
{
    SourceTable = "Vendor Prequalification Entry";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No"; "Entry No")
                {
                }
                field("IFP No."; "IFP No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Procurement Category Code"; "Procurement Category Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
        }
    }
}

page 75041 "Vendor Works Awarded"
{
    SourceTable = "Vendor Works Awarded";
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
                field("Vendor No"; "Vendor No")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field(Description; Description)
                {
                }
                field(Amount; Amount)
                {
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                }
            }
        }
    }
}

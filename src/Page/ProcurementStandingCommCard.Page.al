page 75115 "Procurement Standing Comm Card"
{
    SourceTable = "Procurement Standing Committee";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Committee Type"; "Committee Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Appointment Date"; "Appointment Date")
                {
                }
                field("Appointing Authority"; "Appointing Authority")
                {
                }
                field("Tenure Start Date"; "Tenure Start Date")
                {
                }
                field("Tenure End Date"; "Tenure End Date")
                {
                }
                field("Primary Region"; "Primary Region")
                {
                }
                field("Primary Directorate"; "Primary Directorate")
                {
                }
                field("Primary Department"; "Primary Department")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
            }
            part(Control21; "Proc Standing Committee Member")
            {
                SubPageLink = "Document No." = field("Document No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control17; Outlook)
            {
            }
            systempart(Control18; Notes)
            {
            }
            systempart(Control19; MyNotes)
            {
            }
            systempart(Control20; Links)
            {
            }
        }
    }
}

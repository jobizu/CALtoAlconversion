page 75007 "Law & Regulation Card"
{
    SourceTable = "Procurement Law & Regulation";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Versions"; "No. of Versions")
                {
                }
                field("Current Version No"; "Current Version No")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control10; Outlook)
            {
            }
            systempart(Control11; Notes)
            {
            }
            systempart(Control12; MyNotes)
            {
            }
            systempart(Control13; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Versions)
            {
                RunObject = page "Proc Regulation Version";
                RunPageLink = "Primary Document No" = field(Code);
                Promoted = true;
                Image = Versions;
                PromotedCategory = Process;
            }
            action("Procurement Disputes")
            {
            }
        }
    }
}

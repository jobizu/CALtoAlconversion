page 59136 "File Folio Card"
{
    InsertAllowed = true;
    DeleteAllowed = true;
    ModifyAllowed = true;
    SourceTable = "File Folio Registry";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Folio No"; "Folio No")
                {
                    Editable = true;
                }
                field("Folio Name"; "Folio Name")
                {
                }
                field("File No"; "File No")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created On"; "Created On")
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
        area(Processing)
        {
            action("View File Allocation Entries")
            {
                RunObject = page "File Allocation Entries Lst";
                RunPageLink = "Document No" = field("Document No");
                Promoted = true;
                PromotedIsBig = true;
                Image = JobLines;
                PromotedCategory = Category4;
            }
        }
    }
}

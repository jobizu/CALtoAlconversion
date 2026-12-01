page 59135 "File Folio Registry"
{
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    SourceTable = "File Folio Registry";
    PageType = List;
    CardPageId = "File Folio Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Folio No"; "Folio No")
                {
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

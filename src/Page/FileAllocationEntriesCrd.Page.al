page 59138 "File Allocation Entries Crd"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "File Allocation Entries";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Entry No"; "Entry No")
                {
                }
                field("File No"; "File No")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Folio No"; "Folio No")
                {
                }
                field("Folio Name"; "Folio Name")
                {
                }
                field(Remarks; Remarks)
                {
                    Editable = false;
                    MultiLine = true;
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
}

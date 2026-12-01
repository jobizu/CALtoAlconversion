page 59130 "File Allocation Entries"
{
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    SourceTable = "File Allocation Entries";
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
                field("Document No"; "Document No")
                {
                }
                field("File No"; "File No")
                {
                }
                field("Assign User ID"; "Assign User ID")
                {
                }
                field("Employee No"; "Employee No")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field(Posted; Posted)
                {
                }
                field("Posted By"; "Posted By")
                {
                }
                field("Posted On"; "Posted On")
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
            }
        }
        area(FactBoxes)
        {
            systempart(Control16; Outlook)
            {
            }
            systempart(Control17; Notes)
            {
            }
            systempart(Control18; MyNotes)
            {
            }
            systempart(Control19; Links)
            {
            }
        }
    }
}

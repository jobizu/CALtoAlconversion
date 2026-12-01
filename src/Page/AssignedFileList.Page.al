page 59132 "Assigned File List"
{
    Editable = false;
    SourceTable = "File Receiving Header";
    SourceTableView = where(Status = const(Assigned));
    PageType = List;
    CardPageId = "File Receiving Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(No; No)
                {
                }
                field(Date; Date)
                {
                }
                field("Received From/Sent To"; "Received From/Sent To")
                {
                }
                field("Existing File"; "Existing File")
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
                field("Created By"; "Created By")
                {
                }
                field("Created On"; "Created On")
                {
                }
                field("Assigned To"; "Assigned To")
                {
                }
                field("Assigned To Name"; "Assigned To Name")
                {
                }
                field(Status; Status)
                {
                }
                field("No. Series"; "No. Series")
                {
                }
                field("Assigned to Employee No"; "Assigned to Employee No")
                {
                }
                field("Assigned Employee Email"; "Assigned Employee Email")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control20; Outlook)
            {
            }
            systempart(Control21; Notes)
            {
            }
            systempart(Control22; MyNotes)
            {
            }
            systempart(Control23; Links)
            {
            }
        }
    }
}

page 59117 "Submitted Files List"
{
    Caption = 'File Creation';
    DeleteAllowed = false;
    SourceTable = "Record Creation";
    SourceTableView = where(Status = const(Submitted));
    PageType = List;
    CardPageId = "Record Creation";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("File No"; "File No")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("File Type"; "File Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Registry Code"; "Registry Code")
                {
                }
                field("File Classification"; "File Classification")
                {
                }
                field("File Location"; "File Location")
                {
                }
                field("Creation date"; "Creation date")
                {
                }
                field("Created By"; "Created By")
                {
                }
            }
        }
    }
}
